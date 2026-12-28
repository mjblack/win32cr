# Type-checks every generated file in src/win32cr as one program, without
# building anything. The specs and examples only cover the namespaces they
# require. As always, Crystal does not check methods that nothing calls.
#
#   pwsh scripts/check_bindings.ps1                                 # this machine
#   pwsh scripts/check_bindings.ps1 -Target aarch64-windows-msvc    # another target
[CmdletBinding()]
param([string]$Target = "")

$ErrorActionPreference = "Stop"

if (!$Target) {
  $Target = (crystal version | Select-String -Pattern '^Default target:\s*(\S+)').Matches[0].Groups[1].Value
}

# The metadata marks some types these files need as x64-only, so they do not
# compile for ARM64.
$skip = @()
if ($Target -like "aarch64-*") { $skip += "src/win32cr/system/hypervisor.cr" }

$files = @(Get-ChildItem -Path src/win32cr -Recurse -Filter *.cr |
  ForEach-Object { (Resolve-Path -Relative $_.FullName).Replace('\', '/') -replace '^\./', '' } |
  Where-Object { $_ -notin $skip } | Sort-Object)
if ($files.Count -eq 0) { throw "No bindings found; run this from the repository root" }

$files | ForEach-Object { "require `"./$_`"" } |
  crystal build --no-codegen --target $Target --stdin-filename check_bindings.cr
if ($LASTEXITCODE -ne 0) { throw "The bindings do not compile for $Target" }

Write-Host "$($files.Count) files compile for $Target."
foreach ($file in $skip) { Write-Host "Skipped: $file" }
