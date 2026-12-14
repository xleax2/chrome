# Erzeugt icons\icon{16,32,48,128}.png: ":\\" mit einem Pfeil, der auf die Einfügestelle nach dem Protokoll zeigt.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$dir = Join-Path $PSScriptRoot '..\icons'
New-Item -ItemType Directory -Force $dir | Out-Null

$blue = [System.Drawing.Color]::FromArgb(26, 115, 232)
$accent = [System.Drawing.Color]::FromArgb(255, 193, 7)

foreach ($size in 16, 32, 48, 128) {
  $bmp = New-Object System.Drawing.Bitmap $size, $size
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = 'AntiAlias'
  $g.TextRenderingHint = 'AntiAlias'
  $g.Clear([System.Drawing.Color]::Transparent)

  # Store-Vorgabe: 128er-Icon mit 16 px transparentem Rand
  $pad = if ($size -eq 128) { 16 } else { 0 }
  $s = $size - 2 * $pad
  $g.TranslateTransform($pad, $pad)

  # Hintergrund
  $r = [math]::Max(2, $s * 0.2)
  $w = $s - 1
  $bg = New-Object System.Drawing.Drawing2D.GraphicsPath
  $bg.AddArc(0, 0, 2 * $r, 2 * $r, 180, 90)
  $bg.AddArc($w - 2 * $r, 0, 2 * $r, 2 * $r, 270, 90)
  $bg.AddArc($w - 2 * $r, $w - 2 * $r, 2 * $r, 2 * $r, 0, 90)
  $bg.AddArc(0, $w - 2 * $r, 2 * $r, 2 * $r, 90, 90)
  $bg.CloseFigure()
  $g.FillPath((New-Object System.Drawing.SolidBrush $blue), $bg)

  # ":\\" unten links
  $font = New-Object System.Drawing.Font 'Consolas', ($s * 0.42), ([System.Drawing.FontStyle]::Bold), ([System.Drawing.GraphicsUnit]::Pixel)
  $fmt = [System.Drawing.StringFormat]::GenericTypographic
  $text = ':\\'
  $tw = $g.MeasureString($text, $font, 1000, $fmt).Width
  $tx = $s * 0.06
  $g.DrawString($text, $font, [System.Drawing.Brushes]::White, $tx, $s * 0.45, $fmt)

  # Pfeil nach unten, zeigt auf die Stelle direkt nach "\\"
  $ax = [math]::Min($tx + $tw + $s * 0.1, $s * 0.82)
  $tipY = $s * 0.62
  $head = $s * 0.16
  $pen = New-Object System.Drawing.Pen $accent, ([math]::Max(1.5, $s * 0.09))
  $g.DrawLine($pen, $ax, $s * 0.12, $ax, $tipY - $head * 0.8)
  $tri = [System.Drawing.PointF[]]@(
    (New-Object System.Drawing.PointF ($ax - $head), ($tipY - $head)),
    (New-Object System.Drawing.PointF ($ax + $head), ($tipY - $head)),
    (New-Object System.Drawing.PointF $ax, $tipY)
  )
  $g.FillPolygon((New-Object System.Drawing.SolidBrush $accent), $tri)

  $bmp.Save((Join-Path $dir "icon$size.png"), [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $bmp.Dispose()
}
