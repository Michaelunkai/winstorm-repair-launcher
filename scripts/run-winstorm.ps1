$ErrorActionPreference = 'Stop'

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

    $downloadUrl = 'https://www.carifred.com/winstorm/WinSTORM.zip'
    $baseDir = Join-Path $env:LOCALAPPDATA 'Carifred-WinSTORM'
    $appDir = Join-Path $baseDir 'app'
    $workDir = Join-Path $env:TEMP ('WinSTORM-' + [guid]::NewGuid().ToString('N'))
    $zipPath = Join-Path $workDir 'WinSTORM.zip'

    $exeName = if ([Environment]::Is64BitOperatingSystem) { 'WinSTORM_en64.exe' } else { 'WinSTORM_en.exe' }
    $existingExe = Join-Path $appDir $exeName

    if (-not (Test-Path -LiteralPath $existingExe)) {
        New-Item -ItemType Directory -Force -Path $workDir, $appDir | Out-Null

        Write-Host 'Downloading Carifred Win STORM...'
        Invoke-WebRequest -UseBasicParsing -Uri $downloadUrl -OutFile $zipPath

        $header = New-Object byte[] 4
        $stream = [IO.File]::OpenRead($zipPath)
        try {
            [void]$stream.Read($header, 0, 4)
        } finally {
            $stream.Dispose()
        }
        $signature = ($header | ForEach-Object { $_.ToString('X2') }) -join ' '
        if ($signature -ne '50 4B 03 04') {
            throw "Downloaded file is not a ZIP archive. Header: $signature"
        }

        if (Test-Path -LiteralPath $appDir) {
            Remove-Item -LiteralPath $appDir -Recurse -Force -ErrorAction SilentlyContinue
        }
        New-Item -ItemType Directory -Force -Path $appDir | Out-Null

        Expand-Archive -LiteralPath $zipPath -DestinationPath $appDir -Force
    }

    if (-not (Test-Path -LiteralPath $existingExe)) {
        throw "Win STORM executable not found: $existingExe"
    }

    $auth = Get-AuthenticodeSignature -LiteralPath $existingExe
    Write-Host "Executable signature status: $($auth.Status)"

    $process = Start-Process -FilePath $existingExe -PassThru
    Start-Sleep -Seconds 5
    $running = [bool](Get-Process -Id $process.Id -ErrorAction SilentlyContinue)

    Write-Host "Win STORM launched: $existingExe"
    Write-Host "ProcessId: $($process.Id); RunningAfter5s: $running"

    Remove-Item -LiteralPath $workDir -Recurse -Force -ErrorAction SilentlyContinue
    exit 0
} catch {
    Write-Error $_.Exception.Message
    exit 1
}
