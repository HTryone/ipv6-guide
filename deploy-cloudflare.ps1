<#
  deploy-cloudflare.ps1 —— 把本目录发布到 Cloudflare Pages（项目 ipv6-guide）
  用法：pwsh -File deploy-cloudflare.ps1

  凭据从 D:\perca\S\.DSH\cloudflareapi\账户A-wujiecloud-Taylorpoly26.env 读取
  （CF_API_TOKEN / CF_ACCOUNT_ID），只在进程内注入环境变量，不落盘、不回显。
#>
$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$envFile = 'D:\perca\S\.DSH\cloudflareapi\账户A-wujiecloud-Taylorpoly26.env'
$project = 'ipv6-guide'

if (-not (Test-Path $envFile)) { throw "找不到凭据文件：$envFile" }
Get-Content $envFile -Encoding UTF8 | ForEach-Object {
  if ($_ -match '^\s*([A-Z0-9_]+)\s*=\s*(.+)$') {
    switch ($Matches[1]) {
      'CF_API_TOKEN'   { $env:CLOUDFLARE_API_TOKEN  = $Matches[2].Trim() }
      'CF_ACCOUNT_ID'  { $env:CLOUDFLARE_ACCOUNT_ID = $Matches[2].Trim() }
    }
  }
}
$env:WRANGLER_SEND_METRICS = 'false'
$env:CI = '1'

# 只发布这两个文件，避免把脚本/README 传到站点上
$stage = Join-Path $dir '.deploy'
if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
New-Item -ItemType Directory -Path $stage | Out-Null
Copy-Item (Join-Path $dir 'index.html') $stage
Copy-Item (Join-Path $dir 'ipv6-guide.png') $stage

Push-Location $dir
try {
  npx --yes wrangler@4 pages deploy .deploy --project-name $project --branch main --commit-dirty=true
} finally {
  Pop-Location
  Remove-Item $stage -Recurse -Force -ErrorAction SilentlyContinue
}
