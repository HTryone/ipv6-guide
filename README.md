# 代理软件开启 IPv6

一个单页静态站点：检测本地 IPv6 是否可用，并在本平台支持的代理软件中开启 IPv6 入站开关的设置路径。

> **平台范围**：本平台（<https://wujiecloud.top/>）目前只支持 **V2ray 系列**（V2rayNG / V2rayN）与 **FlClash**。
> 安卓 / Windows 的其余客户端（Bettbox、Flyclash、Clash Meta、Nekobox、Clashmi、Karing、Clash Verge、Clash Party / Sparkle 等）
> 说明**保留在 `index.html` 的 HTML 注释里，没有删除**，后期支持时把注释放开即可恢复。
>
> **iOS 列表原样保留**（Shadowrocket / Loon / Karing / Clashmi），用户明确要求不改动。

- 纯静态、零依赖、无外部字体与脚本，离线可看。
- 响应式：桌面为两列表格，窄屏（≤640px）自动改为「软件名 / 设置路径」纵向卡片。
- 页面底部提供「下载高清长图」，链接到同目录的 `ipv6-guide.png`。

## 目录

| 文件 | 说明 |
|---|---|
| `index.html` | 站点唯一页面（响应式）。改内容只改它。 |
| `ipv6-guide.png` | 由页面渲染出的高清长图（2591×5373，供分享/保存）。 |
| `build-image.ps1` | 重新生成 `ipv6-guide.png` 的脚本。 |
| `.nojekyll` | 让 GitHub Pages 跳过 Jekyll，原样发布静态文件。 |
| `aa/index-full.html` | **全量存档页**：含全部客户端（含已注释的那些），不受平台限制。 |
| `aa/ipv6-guide-full.png` | 全量存档页渲染出的长图（2591×7541）。 |
| `aa/build-full-image.ps1` | 重新生成 `aa/ipv6-guide-full.png` 的脚本。 |

> `aa/` 只做本地/GitHub 存档，`deploy-cloudflare.ps1` **不会**上传它，正式站点仍只有 `index.html` + `ipv6-guide.png`。

## 修改内容

编辑 `index.html` 后重新生成长图：

```powershell
pwsh -File build-image.ps1
```

脚本会读取同目录的 `index.html`，去掉页脚按钮、用本机 Edge/Chrome 以 3 倍缩放截图，并自动裁掉白边，覆盖 `ipv6-guide.png`。没有网络也能跑。

## 本地预览

直接双击 `index.html`，或：

```powershell
python -m http.server 8080
# 打开 http://127.0.0.1:8080/
```

## 部署

**线上地址：<https://ipv6.wujiecloud.top/>**（Cloudflare Pages 项目 `ipv6-guide`，账户 A / Taylorpoly26，zone `wujiecloud.top`）

配套地址：

| 地址 | 说明 |
|---|---|
| <https://ipv6.wujiecloud.top/> | 正式域名（自定义域，Google Trust Services 证书，自动续期） |
| <https://ipv6-guide.pages.dev/> | Pages 默认域名，同样可访问 |
| `ipv6.wujiecloud.top` → CNAME `ipv6-guide.pages.dev` | 已开橙云代理（proxied） |

改完内容后一条命令重新发布：

```powershell
pwsh -File build-image.ps1        # 改了 index.html 才需要，重出长图
pwsh -File deploy-cloudflare.ps1  # 发布到 Cloudflare Pages
```

`deploy-cloudflare.ps1` 从 `D:\perca\S\.DSH\cloudflareapi\账户A-wujiecloud-Taylorpoly26.env`
读取 `CF_API_TOKEN` / `CF_ACCOUNT_ID`，只在进程内注入环境变量交给 wrangler，不落盘、不回显；
只上传 `index.html` 与 `ipv6-guide.png` 两个文件。

> 本仓库也同步在 GitHub（`HTryone/ipv6-guide`）。该仓库的 GitHub Pages **已停用**（早期临时部署，返回 404），
> 正式发布只走上面的 Cloudflare Pages。
>
> 踩坑记录：给 Pages 绑自定义域时，若 CNAME **一开始就开着橙云代理**，HTTP 验证会卡在 `pending`，
> 甚至转成 `error: Verification is in undefined status`。做法是先把该 CNAME 设为 **DNS only**（灰云），
> 等域名 `active`、证书签发后再改回 proxied。本机已按此走过一遍，现在为 proxied + 证书正常。
