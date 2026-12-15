$ErrorActionPreference = "Stop"

$downloadUrl = "https://dl.google.com/android/repository/platform-tools-latest-windows.zip"
$toolsDir = Join-Path $PSScriptRoot "bin"
$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("mla-platform-tools-" + [guid]::NewGuid().ToString("N"))
$zipPath = Join-Path $tempRoot "platform-tools.zip"
$extractDir = Join-Path $tempRoot "extracted"

try {
    New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
    New-Item -ItemType Directory -Path $extractDir -Force | Out-Null
    New-Item -ItemType Directory -Path $toolsDir -Force | Out-Null

    Write-Host "Baixando Android SDK Platform-Tools do Google..."
    Invoke-WebRequest -Uri $downloadUrl -OutFile $zipPath -UseBasicParsing

    Write-Host "Extraindo os arquivos..."
    Expand-Archive -LiteralPath $zipPath -DestinationPath $extractDir -Force

    $packageDir = Join-Path $extractDir "platform-tools"
    if (-not (Test-Path (Join-Path $packageDir "adb.exe")) -or
        -not (Test-Path (Join-Path $packageDir "fastboot.exe"))) {
        throw "O pacote baixado não contém adb.exe e fastboot.exe como esperado."
    }

    Copy-Item -Path (Join-Path $packageDir "*") -Destination $toolsDir -Recurse -Force

    Write-Host ""
    Write-Host "Concluído! ADB e Fastboot estão disponíveis em:"
    Write-Host $toolsDir
    Write-Host ""
    Write-Host "Verificação:"
    & (Join-Path $toolsDir "adb.exe") version
    & (Join-Path $toolsDir "fastboot.exe") --version
}
catch {
    Write-Error ("Não foi possível preparar as ferramentas: " + $_.Exception.Message)
    exit 1
}
finally {
    if (Test-Path $tempRoot) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force
    }
}
