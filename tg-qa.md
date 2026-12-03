# TG 自动回复 · 一条正则 + 一段 Markdown 回复

## 关键词（一条正则，直接粘贴）

```
(?i)(ipv6|v6|ipleak|not\s*reachable|检测|测试|v2ray\s*ng|v2ray\s*n(?!\s*g)|fl\s*clash|clash\s*mi|shadow\s*rocket|小火箭|clash|karing|loon|bettbox|neko\s*box|fly\s*clash|clash\s*verge|clash\s*meta|clash\s*party|sparkle|sing-?box|v2raya|tun|订阅|导入|节点|不生效|没生效|没效果|不成功|还是不行|不行|没用|兼容|连不上|无法连接|连接失败|上不了网|断网|超时|打不开|进不去|404|访问不了|软件|客户端|用什么|用哪个|推荐|哪个好|下载|支持什么|官网|客服|人工|联系|购买|怎么买|续费|^\s*(帮助|help|菜单|教程|开始)\s*$)
```

## 回复内容（Markdown，直接粘贴）

```markdown
**📖 代理软件开启 IPv6**

🔗 [IPv6 教程](https://ipv6.wujiecloud.top/) ｜ [官网](https://wujiecloud.top/)

---

**一、先测有没有 IPv6**

断开代理，打开 [ipleak.net](https://ipleak.net/)

- 看到两条 IP，其中一条是 `2a05:d014:1f70:b000:...` 这种长地址 → **有 IPv6**，继续往下开
- 显示 `IPv6 test not reachable` → **没有 IPv6**，得先检查路由器或运营商

---

**二、各软件开启位置**

| 软件 | 路径 |
|---|---|
| 安卓 V2rayNG | 设置 → VPN 设置 → 启用 IPv6 + IPv6 优先 |
| Windows V2rayN | 设置 → 参数设置 → TUN 模式设置 → 启用 IPv6（**必须用 TUN**） |
| FlClash（安卓/Windows 一样） | 工具 → 常规 → 内核 → 开启 IPv6 |
| iOS 小火箭 | 配置 → 本地文件右侧 ① → 通用 → 启用 IPv6 开、IPv6 优先关 |
| Clashmi | 核心设置 → IPv6 启用 |

改完**彻底退出软件再重开**。

---

**三、本平台只支持**

- ✅ 安卓：V2rayNG / FlClash
- ✅ Windows：V2rayN / FlClash
- ✅ iOS：小火箭 / Clashmi

其他客户端（Karing、Loon、Clash Verge、Clash Meta、NekoBox、Bettbox、sing-box、v2rayA 等）**暂不支持**，建议换上面这几款。

---

**四、还是不生效？换软件**

- 安卓：V2rayNG ↔ FlClash
- Windows：V2rayN ↔ FlClash
- iOS：小火箭 ↔ Clashmi

换前先彻底退出原软件，装好新的、重新导入订阅再开一次。**不要两个同时开着。**

---

**五、订阅与故障**

- **订阅**：复制官网后台链接，软件里「订阅 → 添加/导入」粘贴后更新
- **连不上**：先换节点，再换软件
- **教程打不开**：用备用 [ipv6-guide.pages.dev](https://ipv6-guide.pages.dev/)

---

购买、续费、退款、流量等问题请到[官网](https://wujiecloud.top/)联系客服，或群里 @ 管理员。
```

## 三点说明

1. **Telegram 不支持 Markdown 标题**（`#` 不渲染），所以层级用 `**加粗**` + `---` 分隔线表达，视觉上一样清晰。
2. **表格在 TG 里不会渲染成表格**，会按原样显示成竖线文本。如果你的 bot 只发纯文本，把表格换成列表更稳妥：
   ```
   • 安卓 V2rayNG：设置 → VPN 设置 → 启用 IPv6 + IPv6 优先
   • Windows V2rayN：设置 → 参数设置 → TUN 模式设置 → 启用 IPv6（必须用 TUN）
   ```
3. **MarkdownV2 要转义**：`. - ( ) ! # + = | { } >` 这些字符在 `parse_mode=MarkdownV2` 下必须加反斜杠，上面文案里 `2a05:d014:1f70:b000:...`、`（必须用 TUN）` 都会报错。**建议直接用 `parse_mode=HTML`**，只把 `**粗体**` 换成 `<b>`、`[文字](url)` 换成 `<a href="url">文字</a>`，其余原样，不用转义。
