# Erzeugt dist\url-prefix-<version>.zip für den Upload in den Chrome Web Store.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$root = $PSScriptRoot

$files = @(
  'manifest.json', 'background.js', 'options.html', 'options.js',
  'icons/icon16.png', 'icons/icon32.png', 'icons/icon48.png', 'icons/icon128.png'
)
foreach ($f in $files) {
  if (-not (Test-Path (Join-Path $root $f))) { throw "Fehlt: $f" }
}

$version = (Get-Content (Join-Path $root 'manifest.json') -Raw | ConvertFrom-Json).version
$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null
$zipPath = Join-Path $dist "url-prefix-$version.zip"
if (Test-Path $zipPath) { Remove-Item $zipPath }

$zip = [System.IO.Compression.ZipFile]::Open($zipPath, 'Create')
try {
  foreach ($f in $files) {
    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, (Join-Path $root $f), $f) | Out-Null
  }
} finally {
  $zip.Dispose()
}
Write-Host "Erstellt: $zipPath"
