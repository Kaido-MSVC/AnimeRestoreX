# Downloads the official Qt 6.12.1 source archives of the modules shipped with
# AnimeRestoreX (qtbase, qtimageformats, qttranslations; unmodified) and checks
# them against download.qt.io's md5sums.txt. These archives are published next
# to the release zip to satisfy LGPLv3 / GPLv3 section 6 (Corresponding Source).
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$Root = Split-Path -Parent $PSScriptRoot
$Dest = Join-Path $Root 'third_party\_download\qt-src'
$Base = 'https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/'

# SHA256 recorded on 2026-12-17 after the md5 check passed.
$Expected = [ordered]@{
    'qtbase-everywhere-src-6.12.1.zip'         = 'b6e3d1eeff882e75cd81b95bf73af33a1209e4f829bc3e3d4b15d938e39bf2af'
    'qtimageformats-everywhere-src-6.12.1.zip' = '8f61ad3ba4e4f849d98ed76033db67078b49fcbe8ac10af0e81c9357777c698a'
    'qttranslations-everywhere-src-6.12.1.zip' = 'de90ad5524c10a05690d43824e325f8dcd5aedcec84196d68ee4a4912f95e5f3'
}

New-Item -ItemType Directory -Force $Dest | Out-Null
foreach ($name in $Expected.Keys) {
    $file = Join-Path $Dest $name
    if (-not (Test-Path $file)) {
        Write-Host "Downloading $name"
        Invoke-WebRequest -Uri ($Base + $name) -OutFile $file -UseBasicParsing
    }
    $sha = (Get-FileHash $file -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($sha -ne $Expected[$name]) {
        throw "SHA256 mismatch for $name`n expected $($Expected[$name])`n actual   $sha"
    }
    Write-Host "OK  $name"
}
