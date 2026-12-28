# Checks that every import library the bindings link is in the Windows SDK, for
# x64 and ARM64. A program that calls any function of a namespace links all of
# its libraries, so one that is missing makes the whole namespace unusable, and
# neither the specs nor scripts/check_bindings.ps1 notice.
#
#   pwsh scripts/check_libraries.ps1
#
# To fix a missing library, add its DLL to dll_libraries.json if the library has
# another name or there is none, or to dll_architectures.json if the DLL does not
# exist on that architecture, and run build.ps1.
$ErrorActionPreference = "Stop"

$sdk = "${env:ProgramFiles(x86)}\Windows Kits\10\Lib"
$version = Get-ChildItem -Path $sdk -Directory |
  Where-Object { $_.Name -match '^\d+(\.\d+){3}$' -and (Test-Path "$($_.FullName)\um\x64") -and (Test-Path "$($_.FullName)\um\arm64") } |
  Sort-Object { [version]$_.Name } | Select-Object -Last 1
if (!$version) { throw "No Windows SDK with x64 and ARM64 libraries found in $sdk" }

# Each library, with the condition around it if it is not for every architecture.
$pattern = [regex]'(?m)^[ \t]*(?:\{% if (?<condition>[^\r\n]+) %\}\r?\n[ \t]*)?@\[Link\("(?<library>[^"]+)"'
$links = foreach ($file in Get-ChildItem -Path src/win32cr -Recurse -Filter *.cr) {
  foreach ($match in $pattern.Matches([IO.File]::ReadAllText($file.FullName))) {
    [pscustomobject]@{
      File      = (Resolve-Path -Relative $file.FullName)
      Library   = $match.Groups["library"].Value
      Condition = $match.Groups["condition"].Value
    }
  }
}
if (!$links) { throw "No linked libraries found; run this from the repository root" }

$failed = $false
foreach ($target in @(@{ Name = "x64"; Flag = ":x86_64" }, @{ Name = "arm64"; Flag = ":aarch64" })) {
  $linked = $links | Where-Object { !$_.Condition -or $_.Condition.Contains($target.Flag) }
  $missing = $linked | Where-Object {
    $library = "$($_.Library).lib"
    !(Test-Path "$($version.FullName)\um\$($target.Name)\$library") -and !(Test-Path "$($version.FullName)\ucrt\$($target.Name)\$library")
  }
  foreach ($link in $missing) {
    Write-Host "$($target.Name): $($link.Library).lib is not in the SDK, linked by $($link.File)"
    $failed = $true
  }
  $count = @($linked.Library | Sort-Object -Unique).Count
  Write-Host "$($target.Name): checked $count libraries against Windows SDK $($version.Name)."
}
if ($failed) { throw "The bindings link libraries that the Windows SDK does not have" }
