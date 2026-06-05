$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$launcher = Join-Path $root 'launch-winstorm.ps1'
$runner = Join-Path $root 'scripts\run-winstorm.ps1'

foreach ($path in @($launcher, $runner)) {
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Required script missing: $path"
    }

    $null = [scriptblock]::Create((Get-Content -LiteralPath $path -Raw))
    Write-Host "parse-ok: $path"
}

& $launcher
if ($LASTEXITCODE -ne 0) {
    throw "Launcher failed with exit code $LASTEXITCODE"
}

Write-Host 'verification-ok'
