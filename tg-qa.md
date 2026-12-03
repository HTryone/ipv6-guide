# TG 自动回复 · 关键词 + HTML 回复

## 关键词（一条正则，直接粘贴到机器人）

```
(?i)(ipv6|v6|ipleak|not\s*reachable|检测|测试|v2ray\s*ng|v2ray\s*n(?!\s*g)|fl\s*clash|clash\s*mi|shadow\s*rocket|小火箭|clash|karing|loon|bettbox|neko\s*box|fly\s*clash|clash\s*verge|clash\s*meta|clash\s*party|sparkle|sing-?box|v2raya|tun|订阅|导入|节点|不生效|没生效|没效果|不成功|还是不行|不行|没用|兼容|连不上|无法连接|连接失败|上不了网|断网|超时|打不开|进不去|404|访问不了|软件|客户端|用什么|用哪个|推荐|哪个好|下载|支持什么|官网|客服|人工|联系|购买|怎么买|续费|^\s*(帮助|help|菜单|教程|开始)\s*$)
```

## 回复内容

完整 HTML 在 [`tg-reply.html`](tg-reply.html)，直接复制文件内容粘贴到机器人的回复框。

**关键设置：`parse_mode=HTML`**（不设就是纯文本，标签会原样显示）

```html
<b>📖 代理软件开启 IPv6</b>

🔗 <a href="https://ipv6.wujiecloud.top/">IPv6 教程</a> ｜ <a href="https://wujiecloud.top/">官网</a>

━━━━━━━━━━━━━━

<b>一、先测有没有 IPv6</b>

断开代理，打开 <a href="https://ipleak.net/">ipleak.net</a>

• 看到两条 IP，其中一条是 <code>2a05:d014:1f70:b000:...</code> 这种长地址 → <b>有 IPv6</b>，继续往下开
• 显示 <code>IPv6 test not reachable</code> → <b>没有 IPv6</b>，得先检查路由器或运营商

━━━━━━━━━━━━━━

<b>二、各软件开启位置</b>

• <b>安卓 V2rayNG</b>：设置 → VPN 设置 → 启用 IPv6 + IPv6 优先
• <b>Windows V2rayN</b>：设置 → 参数设置 → TUN 模式设置 → 启用 IPv6（必须用 TUN）
• <b>FlClash</b>（安卓 / Windows 一样）：工具 → 常规 → 内核 → 开启 IPv6
• <b>iOS 小火箭</b>：配置 → 本地文件右侧 ① → 通用 → 启用 IPv6 开、IPv6 优先关
• <b>Clashmi</b>：核心设置 → IPv6 启用

改完<b>彻底退出软件再重开</b>。

━━━━━━━━━━━━━━

<b>三、本平台只支持</b>

• ✅ 安卓：V2rayNG / FlClash
• ✅ Windows：V2rayN / FlClash
• ✅ iOS：小火箭 / Clashmi

其他客户端（Karing、Loon、Clash Verge、Clash Meta、NekoBox、Bettbox、sing-box、v2rayA 等）<b>暂不支持</b>，建议换上面这几款。

━━━━━━━━━━━━━━

<b>四、还是不生效？换软件</b>

• 安卓：V2rayNG ↔ FlClash
• Windows：V2rayN ↔ FlClash
• iOS：小火箭 ↔ Clashmi

换前先彻底退出原软件，装好新的、重新导入订阅再开一次。<b>不要两个同时开着。</b>

━━━━━━━━━━━━━━

<b>五、订阅与故障</b>

• <b>订阅</b>：复制官网后台链接，软件里「订阅 → 添加/导入」粘贴后更新
• <b>连不上</b>：先换节点，再换软件
• <b>教程打不开</b>：用备用 <a href="https://ipv6-guide.pages.dev/">ipv6-guide.pages.dev</a>

━━━━━━━━━━━━━━

购买、续费、退款、流量等问题请到 <a href="https://wujiecloud.top/">官网</a> 联系客服，或群里 @ 管理员。
```

## TG 支持的 HTML 标签（只有这几个）

| 标签 | 效果 |
|---|---|
| `<b>粗体</b>` / `<strong>` | **粗体** |
| `<i>斜体</i>` / `<em>` | *斜体* |
| `<u>下划线</u>` | 下划线 |
| `<s>删除线</s>` / `<strike>` | ~~删除线~~ |
| `<code>等宽</code>` | `等宽` |
| `<pre>代码块</pre>` | 整块等宽 |
| `<a href="url">文字</a>` | 超链接 |
| `<tg-spoiler>隐藏</tg-spoiler>` | 点击显示 |

**不支持**：`<p>` `<div>` `<br>` `<h1>` `<table>` `<ul>` `<li>` `<span>` `<hr>` —— 换行直接用真实换行符，列表用 `•`，分隔线用 `━━━` 字符画。

## 为什么上一版解析不了

| 写法 | TG 表现 |
|---|---|
| `**粗体**` | 原样显示星号 |
| `---` | 原样显示三个减号 |
| `# 标题` | 原样显示井号 |
| `\| 表格 \|` | TG 无表格语法，原样显示竖线 |
| `- 列表` | 减号紧贴文字，显示成 `-看到` |

## 两个注意点

1. **`<` `>` `&` 必须转义**：写成 `&lt;` `&gt;` `&amp;`。上面文案没有这三个字符，可直接用。
2. **单条消息上限 4096 字符**：上面这段约 900 字符，没问题。若以后加长超过限制，需要拆成两条发送。
