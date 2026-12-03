<#
  build-full-image.ps1 —— 由 aa/index-full.html 生成全量存档长图 aa/ipv6-guide-full.png
  用法：pwsh -File aa/build-full-image.ps1
  依赖：Edge 或 Chrome；无需网络。

  与根目录 build-image.ps1 同一套原理，只是输入/输出都落在 aa/ 下：
  去掉页脚的下载按钮与卡片外框/背景，再用无头浏览器 3 倍缩放截图 → 自动裁掉白边。
#>
$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$html = Join-Path $dir 'index-full.html'
$tmp  = Join-Path $dir '_full.html'
$raw  = Join-Path $dir '_full_raw.png'
$out  = Join-Path $dir 'ipv6-guide-full.png'

if (-not (Test-Path $html)) { throw "找不到源文件：$html" }

# 1. 取正文，去掉页脚
$h = Get-Content $html -Raw -Encoding UTF8
$h = [regex]::Replace($h, '(?s)<footer class="page-foot">.*?</footer>', '')

# 2. 追加"长图模式"覆盖样式
$override = @'
<style id="share-mode">
  body { background: #ffffff !important; padding: 16px 0 !important; }
  .card { width: 900px !important; max-width: none !important; border: 0 !important;
          box-shadow: none !important; border-radius: 0 !important;
          padding: 10px 30px 6px !important; }
</style>
'@
$h = $h -replace '(?=</head>)', $override
Set-Content -Path $tmp -Value $h -Encoding UTF8 -NoNewline

# 3. 找浏览器
$cands = @(
  'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe',
  'C:\Program Files\Microsoft\Edge\Application\msedge.exe',
  'C:\Program Files\Google\Chrome\Application\chrome.exe'
) | Where-Object { Test-Path $_ }
if (-not $cands) { throw '找不到 Edge / Chrome，无法渲染。' }
$browser = $cands[0]

# 4. 3 倍缩放截图
if (Test-Path $raw) { Remove-Item $raw -Force }
& $browser --headless=new --disable-gpu --hide-scrollbars `
    --force-device-scale-factor=3 --window-size=960,12000 `
    --screenshot="$raw" ("file:///" + ($tmp -replace '\\','/')) 2>&1 | Out-Null
if (-not (Test-Path $raw)) { throw '截图失败：没有生成 _full_raw.png' }

# 5. 裁白边 + 存 PNG
Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile($raw)
try {
  $w = $bmp.Width; $hgt = $bmp.Height
  $left = $w; $right = -1; $top = $hgt; $bottom = -1
  $step = 2
  for ($y = 0; $y -lt $hgt; $y += $step) {
    for ($x = 0; $x -lt $w; $x += $step) {
      $c = $bmp.GetPixel($x, $y)
      if ($c.R -lt 245 -or $c.G -lt 245 -or $c.B -lt 245) {
        if ($x -lt $left)  { $left = $x }
        if ($x -gt $right) { $right = $x }
        if ($y -lt $top)   { $top = $y }
        if ($y -gt $bottom){ $bottom = $y }
      }
    }
  }
  if ($right -lt 0) { throw '截图全白，渲染可能失败。' }
  $pad = 36
  $x0 = [Math]::Max(0, $left - $pad)
  $y0 = [Math]::Max(0, $top - $pad)
  $x1 = [Math]::Min($w - 1, $right + $pad)
  $y1 = [Math]::Min($hgt - 1, $bottom + $pad)
  $rw = $x1 - $x0 + 1; $rh = $y1 - $y0 + 1
  $rect = New-Object System.Drawing.Rectangle($x0, $y0, $rw, $rh)
  $cropped = $bmp.Clone($rect, $bmp.PixelFormat)
  $cropped.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
  $cropped.Dispose()
} finally {
  $bmp.Dispose()
}

Remove-Item $tmp, $raw -Force -ErrorAction SilentlyContinue
$fi = Get-Item $out
"OK -> $($fi.Name)  $([math]::Round($fi.Length/1KB)) KB  ${rw}x${rh}"
