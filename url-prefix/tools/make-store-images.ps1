# Rendert die Store-Grafiken mit Chrome headless nach store\:
#   screenshot-1280x800.png  (Screenshot)
#   promo-440x280.png        (kleine Werbegrafik)
$ErrorActionPreference = 'Stop'
$chrome = "$env:ProgramFiles\Google\Chrome\Application\chrome.exe"
if (-not (Test-Path $chrome)) { throw "Chrome nicht gefunden: $chrome" }

$src = Join-Path $PSScriptRoot 'store'
$out = Join-Path $PSScriptRoot '..\store'
New-Item -ItemType Directory -Force $out | Out-Null
$out = (Resolve-Path $out).Path

$images = @(
  @{ Page = 'screenshot.html'; File = 'screenshot-1280x800.png'; Size = '1280,800' },
  @{ Page = 'promo.html';      File = 'promo-440x280.png';       Size = '440,280' }
)
foreach ($img in $images) {
  $url = ([Uri](Join-Path $src $img.Page)).AbsoluteUri
  $target = Join-Path $out $img.File
  & $chrome --headless --disable-gpu --hide-scrollbars --allow-file-access-from-files `
    "--window-size=$($img.Size)" "--screenshot=$target" $url 2>$null | Out-Null
  if (-not (Test-Path $target)) { throw "Nicht erzeugt: $target" }
  Write-Host "Erstellt: $target"
}
