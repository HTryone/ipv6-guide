# TG 自动回复 · 一条正则 + 一段话

## 关键词（一条正则，直接粘贴）

```
(?i)(ipv6|v6|ipleak|not\s*reachable|检测|测试|v2ray\s*ng|v2ray\s*n(?!\s*g)|fl\s*clash|clash\s*mi|shadow\s*rocket|小火箭|clash|karing|loon|bettbox|neko\s*box|fly\s*clash|clash\s*verge|clash\s*meta|clash\s*party|sparkle|sing-?box|v2raya|tun|订阅|导入|节点|不生效|没生效|没效果|不成功|还是不行|不行|没用|兼容|连不上|无法连接|连接失败|上不了网|断网|超时|打不开|进不去|404|访问不了|软件|客户端|用什么|用哪个|推荐|哪个好|下载|支持什么|官网|客服|人工|联系|购买|怎么买|续费|^\s*(帮助|help|菜单|教程|开始)\s*$)
```

## 回复内容（直接粘贴）

```
📖 IPv6 教程：https://ipv6.wujiecloud.top/ ｜ 官网：https://wujiecloud.top/

先测：断开代理打开 https://ipleak.net/ ，能看到两条 IP、其中一条是 2a05:d014:1f70:b000:... 这种长地址就有 IPv6；显示 IPv6 test not reachable 说明没有，得先检查路由器或运营商。

开启位置：
· 安卓 V2rayNG：设置 → VPN 设置 → 启用 IPv6 + IPv6 优先
· Windows V2rayN：设置 → 参数设置 → TUN 模式设置 → 启用 IPv6（必须用 TUN）
· FlClash（安卓/Windows 一样）：工具 → 常规 → 内核 → 开启 IPv6
· iOS 小火箭：配置 → 本地文件右侧 ① → 通用 → 启用 IPv6 开、IPv6 优先关
· Clashmi：核心设置 → IPv6 启用
改完彻底退出软件再重开。

本平台只支持 V2rayNG / V2rayN / FlClash / 小火箭 / Clashmi，其他客户端（Karing、Loon、Clash Verge、Clash Meta、NekoBox、Bettbox、sing-box、v2rayA 等）暂不支持，建议换上面这几款。

还是不生效就换软件：安卓 V2rayNG ↔ FlClash，Windows V2rayN ↔ FlClash，iOS 小火箭 ↔ Clashmi。换前先彻底退出原软件，装好新的、重新导入订阅再开一次，不要两个同时开着。

订阅：复制官网后台链接，软件里「订阅 → 添加/导入」粘贴后更新。连不上先换节点再换软件。教程打不开用备用 https://ipv6-guide.pages.dev/ 。

购买、续费、退款、流量等问题请到官网联系客服或群里 @ 管理员。
```
