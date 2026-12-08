# Simple Viewer 아이콘 PNG 생성 (app/icon.svg와 같은 모양)
# 사용: powershell -ExecutionPolicy Bypass -File tools\make-icons.ps1
# 휴대폰이 모서리를 알아서 둥글게 자르므로 PNG는 네모 꽉 찬 바탕으로 만듦
Add-Type -AssemblyName System.Drawing
$app = Join-Path $PSScriptRoot '..\app'
$bg = [System.Drawing.ColorTranslator]::FromHtml('#9CC79A')

function New-Icon([int]$size, [string]$file) {
  $bmp = New-Object System.Drawing.Bitmap $size, $size
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = 'AntiAlias'; $g.PixelOffsetMode = 'HighQuality'
  $g.Clear($bg)
  $k = $size / 512.0
  $P = { param($x, $y) New-Object System.Drawing.PointF ([float]($x * $k)), ([float]($y * $k)) }
  # S: 둥근 끝 굵은 곡선
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $path.AddBezier((& $P 318 168), (& $P 304 144), (& $P 278 130), (& $P 248 130))
  $path.AddBezier((& $P 248 130), (& $P 208 130), (& $P 178 154), (& $P 178 186))
  $path.AddBezier((& $P 178 186), (& $P 178 220), (& $P 208 234), (& $P 248 244))
  $path.AddBezier((& $P 248 244), (& $P 288 254), (& $P 322 270), (& $P 322 306))
  $path.AddBezier((& $P 322 306), (& $P 322 340), (& $P 290 366), (& $P 246 366))
  $path.AddBezier((& $P 246 366), (& $P 212 366), (& $P 184 350), (& $P 170 324))
  $pen = New-Object System.Drawing.Pen ([System.Drawing.Color]::White), ([float](46 * $k))
  $pen.StartCap = 'Round'; $pen.EndCap = 'Round'; $pen.LineJoin = 'Round'
  $g.DrawPath($pen, $path)
  # 작은 v
  $pen2 = New-Object System.Drawing.Pen ([System.Drawing.Color]::White), ([float](16 * $k))
  $pen2.StartCap = 'Round'; $pen2.EndCap = 'Round'; $pen2.LineJoin = 'Round'
  $g.DrawLines($pen2, [System.Drawing.PointF[]]@((& $P 352 340), (& $P 374 384), (& $P 396 340)))
  $g.Dispose()
  $bmp.Save((Join-Path $app $file), [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
  Write-Output "$file ($size px)"
}
New-Icon 512 'icon-512.png'
New-Icon 192 'icon-192.png'
New-Icon 180 'apple-touch-icon.png'
