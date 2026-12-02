# 代理软件开启 IPv6

一个单页静态站点：检测本地 IPv6 是否可用，并在常用代理软件（安卓 / iOS / Windows）中开启 IPv6 入站开关的设置路径。

- 纯静态、零依赖、无外部字体与脚本，离线可看。
- 响应式：桌面为两列表格，窄屏（≤640px）自动改为「软件名 / 设置路径」纵向卡片。
- 页面底部提供「下载高清长图」，链接到同目录的 `ipv6-guide.png`。

## 目录

| 文件 | 说明 |
|---|---|
| `index.html` | 站点唯一页面（响应式）。改内容只改它。 |
| `ipv6-guide.png` | 由页面渲染出的高清长图（2591×7213，供分享/保存）。 |
| `build-image.ps1` | 重新生成 `ipv6-guide.png` 的脚本。 |
| `.nojekyll` | 让 GitHub Pages 跳过 Jekyll，原样发布静态文件。 |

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

仓库根目录即站点根目录，`main` 分支作为 GitHub Pages 的发布源（Settings → Pages → Source: Deploy from a branch → `main` / `/ (root)`）。
