# Checks the import libraries of the bindings, for x64 and ARM64. Programs link
# them when they are built with -Dwin32cr_link or call the C functions directly:
#
# - Every library is in the Windows SDK. A program that links any function of a
#   namespace links all of its libraries, so one that is missing makes the whole
#   namespace unusable there.
# - Every function is in one of the libraries of its namespace, or in one that
#   Crystal always links.
# - That library takes the function from the DLL that the bindings load it from
#   otherwise. If not, the metadata probably names the wrong DLL.
#
# Neither the specs nor scripts/check_bindings.ps1 notice such mistakes.
#
#   pwsh scripts/check_libraries.ps1
#
# To fix one, add the DLL or the function to dll_libraries.json, with the library
# that has it or null if there is none, and run build.ps1. If it does not exist on
# one architecture, use dll_architectures.json or a rule in overrides.json, which
# also has rules for functions that are in another DLL.
$ErrorActionPreference = "Stop"

# Functions that no library has, or that it takes from another DLL, and why that is
# right. By name, so that this script reports new ones.
$known = @{}
@(
  @{
    Reason    = "lz32.dll forwards these to kernel32.dll"
    Namespace = "Storage::FileSystem"
    Functions = "CopyLZFile", "GetExpandedNameA", "GetExpandedNameW", "LZClose", "LZCopy", "LZDone", "LZInit", "LZOpenFileA", "LZOpenFileW", "LZRead", "LZSeek", "LZStart"
  }
  @{
    Reason    = "The API set leads to kernel32.dll"
    Namespace = "Storage::FileSystem"
    Functions = "BuildIoRingCancelRequest", "BuildIoRingReadFile", "BuildIoRingRegisterBuffers", "BuildIoRingRegisterFileHandles", "CloseIoRing", "CreateIoRing",
      "GetIoRingInfo", "IsIoRingOpSupported", "PopIoRingCompletion", "QueryIoRingCapabilities", "SetIoRingCompletionEvent", "SubmitIoRing"
  }
  @{
    Reason    = "ntdsapi.dll forwards these to dsparse.dll"
    Namespace = "Networking::ActiveDirectory"
    Functions = "DsCrackSpn2A", "DsCrackSpn2W", "DsCrackSpn3W", "DsCrackSpn4W", "DsCrackSpnA", "DsCrackSpnW", "DsCrackUnquotedMangledRdnA", "DsCrackUnquotedMangledRdnW",
      "DsGetRdnW", "DsIsMangledDnA", "DsIsMangledDnW", "DsIsMangledRdnValueA", "DsIsMangledRdnValueW", "DsMakeSpnA", "DsMakeSpnW", "DsQuoteRdnValueA", "DsQuoteRdnValueW",
      "DsUnquoteRdnValueA", "DsUnquoteRdnValueW"
  }
  @{
    Reason    = "kernel32.dll has it too"
    Namespace = "Globalization"
    Functions = "IdnToNameprepUnicode"
  }
  @{
    Reason    = "Only the ARM64 library names winml.dll, the x64 one and the metadata do not"
    Namespace = "AI::MachineLearning::WinML"
    Functions = "MLCreateOperatorRegistry"
  }
) | ForEach-Object { foreach ($name in $_.Functions) { $known["$($_.Namespace)::$name"] = $_.Reason } }

# Linked into every Crystal program.
$default = "advapi32", "dbghelp", "kernel32", "ntdll", "ole32", "shell32", "ucrt", "ws2_32"

$sdk = "${env:ProgramFiles(x86)}\Windows Kits\10\Lib"
$version = Get-ChildItem -Path $sdk -Directory |
  Where-Object { $_.Name -match '^\d+(\.\d+){3}$' -and (Test-Path "$($_.FullName)\um\x64") -and (Test-Path "$($_.FullName)\um\arm64") } |
  Sort-Object { [version]$_.Name } | Select-Object -Last 1
if (!$version) { throw "No Windows SDK with x64 and ARM64 libraries found in $sdk" }

# The bytes of a library and where in them each symbol is, or $null if the SDK does
# not have the library.
$tables = @{}
function Get-Library([string]$library, [string]$architecture) {
  $key = "$architecture/$library"
  if (!$tables.ContainsKey($key)) {
    $path = "um", "ucrt" | ForEach-Object { "$($version.FullName)\$_\$architecture\$library.lib" } | Where-Object { Test-Path $_ } | Select-Object -First 1
    $tables[$key] = $null
    if ($path) {
      # The first member of the archive starts at 68, after its header: how many
      # symbols there are, the position of each one's member, then the names. All
      # numbers are big-endian.
      $bytes = [IO.File]::ReadAllBytes($path)
      $size = [int][Text.Encoding]::ASCII.GetString($bytes, 56, 10)
      $count = [Net.IPAddress]::NetworkToHostOrder([BitConverter]::ToInt32($bytes, 68))
      $start = 72 + 4 * $count
      $names = [Text.Encoding]::ASCII.GetString($bytes, $start, 68 + $size - $start).Split([char]0)
      $symbols = [Collections.Generic.Dictionary[string, int]]::new($count)
      # Backwards, because the linker takes the first of several.
      for ($i = $count - 1; $i -ge 0; $i--) { $symbols[$names[$i]] = 72 + 4 * $i }
      $tables[$key] = @{ Name = $library; Bytes = $bytes; Symbols = $symbols }
    }
  }
  $tables[$key]
}

# The DLL that a library takes a symbol from, or $null if the code is in the library.
function Get-ImportDll($library, [string]$symbol) {
  $bytes = $library.Bytes
  $member = 60 + [Net.IPAddress]::NetworkToHostOrder([BitConverter]::ToInt32($bytes, $library.Symbols[$symbol]))
  # An import is a header of 20 bytes, which starts with 0, 0xffff and 0, the
  # symbol and the DLL. Objects start with other numbers.
  if ([BitConverter]::ToUInt32($bytes, $member) -ne 4294901760 -or [BitConverter]::ToUInt16($bytes, $member + 4) -ne 0) { return $null }
  $start = [Array]::IndexOf($bytes, [byte]0, $member + 20) + 1
  [Text.Encoding]::ASCII.GetString($bytes, $start, [Array]::IndexOf($bytes, [byte]0, $start) - $start).ToLowerInvariant()
}

# Libraries and functions, with the condition around them if they are not for
# every architecture.
$condition = '(?:\{% if (?<condition>[^\r\n]*flag\?\(:(?:x86_64|aarch64|i386)\)[^\r\n]*) %\}\r?\n(?:[ \t]*#[^\r\n]*\r?\n)*[ \t]*)?'
$libraryPattern = [regex]('(?m)^[ \t]*' + $condition + '@\[Link\("(?<name>[^"]+)"')
$functionPattern = [regex]('(?m)^[ \t]*' + $condition + 'fun (?<name>\w+)(?: = (?<symbol>\w+))?')
$callPattern = [regex]'LibCBridge\.call C\.(?<name>\w+)[^\r\n]*?, "(?<dll>[^"\r\n]+)"'
$files = foreach ($file in Get-ChildItem -Path src/win32cr -Recurse -Filter *.cr) {
  $source = [IO.File]::ReadAllText($file.FullName)
  $functions = $functionPattern.Matches($source)
  if ($functions.Count -gt 0) {
    $dlls = @{}
    foreach ($call in $callPattern.Matches($source)) { $dlls[$call.Groups["name"].Value] = $call.Groups["dll"].Value }
    [pscustomobject]@{
      Path      = (Resolve-Path -Relative $file.FullName)
      Namespace = [regex]::Match($source, '(?m)^module Win32cr::(\S+)').Groups[1].Value
      Libraries = $libraryPattern.Matches($source)
      Functions = $functions
      Dlls      = $dlls
    }
  }
}
if (!$files) { throw "No functions found; run this from the repository root" }

$failed = $false
$unused = [Collections.Generic.HashSet[string]]::new([string[]]$known.Keys)
foreach ($target in @(@{ Name = "x64"; Flag = ":x86_64" }, @{ Name = "arm64"; Flag = ":aarch64" })) {
  $linked = [Collections.Generic.HashSet[string]]::new()
  $count = 0
  foreach ($file in $files) {
    $libraries = [Collections.Generic.List[object]]::new()
    foreach ($library in $default) { $libraries.Add((Get-Library $library $target.Name)) }
    foreach ($match in $file.Libraries) {
      if ($match.Groups["condition"].Success -and !$match.Groups["condition"].Value.Contains($target.Flag)) { continue }
      $library = $match.Groups["name"].Value
      [void]$linked.Add($library)
      $found = Get-Library $library $target.Name
      if ($null -eq $found) {
        Write-Host "$($target.Name): $library.lib is not in the SDK, linked by $($file.Path)"
        $failed = $true
      } else { $libraries.Add($found) }
    }
    foreach ($match in $file.Functions) {
      if ($match.Groups["condition"].Success -and !$match.Groups["condition"].Value.Contains($target.Flag)) { continue }
      $count++
      $name = $match.Groups["name"].Value
      $symbol = if ($match.Groups["symbol"].Success) { $match.Groups["symbol"].Value } else { $name }
      $dll = $file.Dlls[$name]
      $problem = "no linked library has $symbol"
      foreach ($library in $libraries) {
        if (!$library.Symbols.ContainsKey($symbol)) { continue }
        $imported = Get-ImportDll $library $symbol
        if (!$imported -or $imported -eq $dll) { $problem = $null; break }
        $problem = "$symbol is loaded from $dll, but $($library.Name).lib takes it from $imported"
      }
      if (!$problem) { continue }
      if ($known.ContainsKey("$($file.Namespace)::$name")) {
        [void]$unused.Remove("$($file.Namespace)::$name")
      } else {
        Write-Host "$($target.Name): $problem, declared by $($file.Path)"
        $failed = $true
      }
    }
  }
  Write-Host "$($target.Name): checked $($linked.Count) libraries and $count functions against Windows SDK $($version.Name)."
}
foreach ($name in $unused) {
  Write-Host "$name is listed as a known exception, but nothing is wrong with it or it is gone"
  $failed = $true
}
if ($failed) { throw "Some functions of the bindings cannot be linked or loaded" }
