$ErrorActionPreference = 'Stop'

$runner = Join-Path $PSScriptRoot 'scripts\run-winstorm.ps1'
if (-not (Test-Path -LiteralPath $runner)) {
    throw "Runner not found: $runner"
}

& $runner
exit $LASTEXITCODE
