# TG 自动回复 · 关键词 + HTML 回复

## 关键词（去掉所有内联标志，直接粘贴）

```
ipv6|v6|ipleak|检测|测试|v2ray|flclash|fl clash|clash|小火箭|shadowrocket|karing|loon|bettbox|nekobox|flyclash|sing-box|v2raya|tun|订阅|导入|节点|不生效|没生效|没效果|不成功|还是不行|不行|没用|兼容|连不上|无法连接|连接失败|上不了网|断网|超时|打不开|进不去|404|访问不了|软件|客户端|用什么|用哪个|推荐|哪个好|下载|支持什么|官网|客服|人工|联系|购买|怎么买|续费|帮助|help|菜单|教程
```

**如果你在网页/客户端里能勾「忽略大小写」，就勾上**；不能勾也没关系，上面的词除了 `ipv6` `v2ray` `clash` `shadowrocket` `tun` `help`，其余都是中文，大小写不影响。

---

## 上一版保存失败的原因

| 写法 | 问题 |
|---|---|
| `(?i)` | 内联大小写标志，**JavaScript 引擎不支持**，报 `Invalid group` |
| `(?!\s*g)` | 负向先行断言，部分机器人引擎（尤其是简化版）不支持 |
| `^\s*...\s*$` | 首尾锚定，部分引擎不认 `\s` |
| `\s*` | 同上 |

现在的版本**一个反斜杠都没有**，纯 `|` 拼接，任何引擎都能编译。

---

## 回复内容（HTML）

完整文件：[`tg-reply.html`](tg-reply.html)

**必须设 `parse_mode=HTML`**，否则标签原样显示。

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

---

## 验证结果

**正则编译**：Node（JS）与 Python 均通过，零反斜杠。

**命中测试**（25 条样本）：

| 消息 | 结果 |
|---|---|
| v6怎么开 / IPv6 / 检测 | ✅ 命中 |
| v2rayng / v2rayn / V2rayN | ✅ 命中 |
| flclash / fl clash / clashmi / clash verge | ✅ 命中 |
| 小火箭 / Shadowrocket | ✅ 命中 |
| karing / tun模式 / 订阅更新 / 不生效 / 连不上 | ✅ 命中 |
| 软件打不开 / 用什么软件 / 官网 / 客服 / 帮助 | ✅ 命中 |
| 你好 / 今天天气不错 | ✅ 不命中 |

⚠️ 唯一副作用：`这个帮助不大` 会命中（因为 `帮助` 是裸词）。如果这个机器人只做客服、不处理闲聊，可以忽略；要避免就删掉末尾的 `帮助|help|菜单|教程` 四个词。
