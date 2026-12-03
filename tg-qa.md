# TG 自动回复 · 一问一答

> 每条 = 1 个关键词正则 + 1 段回复。按编号顺序匹配，命中即停。
> 官网 https://wujiecloud.top/ ｜ 教程 https://ipv6.wujiecloud.top/ ｜ 备用 https://ipv6-guide.pages.dev/

---

## Q1
**问：怎么判断我的网络有没有 IPv6？**

关键词：`(?i)(ipleak|not\s*reachable|检测|测试|(v6|ipv6).{0,6}(怎么开|怎么设置|如何开|如何设置|怎么开启|如何开启|开不了|打不开)|(有没有|支持).{0,3}v6)`

答：
先确认你的网络真的有 IPv6，否则开了也没用。断开所有代理（关掉代理软件和系统代理），打开 https://ipleak.net/ ，如果能看到两条 IP、其中一条是 2a05:d014:1f70:b000:... 这种一长串地址，说明本地有 IPv6，可以继续往下开；如果显示 IPv6 test not reachable. (error)，说明本地没有 IPv6，需要先检查运营商或路由器——路由器要开启 IPv6，部分光猫需要改桥接。教程：https://ipv6.wujiecloud.top/

---

## Q2
**问：本平台支持哪些软件？**

关键词：`(软件|客户端|用什么|用哪个|推荐|哪个好|下载|支持什么|支持哪些)`

答：
本平台目前只支持这两款，其他客户端暂不保证可用：安卓用 V2rayNG 或 FlClash，Windows 用 V2rayN 或 FlClash，iOS 用小火箭 Shadowrocket 或 Clashmi。推荐组合是安卓首选 V2rayNG、需要规则分流再用 FlClash，Windows 首选 V2rayN，iOS 首选小火箭。各软件 IPv6 开关位置：https://ipv6.wujiecloud.top/

---

## Q3
**问：安卓 V2rayNG 怎么开 IPv6？**

关键词：`(?i)v2ray\s*ng`

答：
V2rayNG 在「设置 → VPN 设置」，打开「启用 IPv6」和「IPv6 优先」两个开关。改完一定要彻底退出软件再重新打开，后台也要划掉，然后重新测一次。教程：https://ipv6.wujiecloud.top/

---

## Q4
**问：Windows V2rayN 怎么开 IPv6？**

关键词：`(?i)v2ray\s*n(?!\s*g)`

答：
V2rayN 在「设置 → 参数设置 → TUN 模式设置」启用 IPv6，注意必须用 TUN 模式才会生效，不开 TUN 这个开关等于没开。改完彻底退出软件再重新打开。教程：https://ipv6.wujiecloud.top/

---

## Q5
**问：FlClash 怎么开 IPv6？**

关键词：`(?i)fl\s*clash`

答：
FlClash 在「工具 → 常规 → 内核」打开「IPv6」，安卓和 Windows 路径完全一样。改完彻底退出软件再重新打开，然后重新测一次。教程：https://ipv6.wujiecloud.top/

---

## Q6
**问：iOS 小火箭怎么开 IPv6？**

关键词：`(?i)(shadow\s*rocket|小火箭)`

答：
小火箭在「配置 → 本地文件右侧的 ① → 通用」，打开「启用 IPv6」、关闭「IPv6 优先」。注意是开一个关一个，两个都开反而容易出问题。改完划掉后台重新打开小火箭。教程：https://ipv6.wujiecloud.top/

---

## Q7
**问：Clashmi 怎么开 IPv6？**

关键词：`(?i)clash\s*mi`

答：
Clashmi 在「核心设置」打开「IPv6 启用」，iOS 和安卓路径相同。改完彻底退出软件再重新打开。教程：https://ipv6.wujiecloud.top/

---

## Q8
**问：按教程设置了，IPv6 还是不生效怎么办？**

关键词：`(不生效|没生效|没用|不行|没效果|不成功|兼容|连不上|用不了|失败|还是不行)`

答：
多半是客户端和本机系统或节点存在兼容性问题，这种情况反复调参数往往没用，换一款软件通常更快解决：安卓在 V2rayNG 和 FlClash 之间互换，Windows 在 V2rayN 和 FlClash 之间互换，iOS 在小火箭和 Clashmi 之间互换。操作要点是先彻底退出原软件（后台也要划掉），装好另一款，重新导入订阅，再按教程开启 IPv6 测一次。千万不要两个客户端同时开着，会抢 TUN 或 VPN 造成冲突。两款都试过还是不行请联系我们：https://wujiecloud.top/

---

## Q9
**问：我用的 Karing / Loon / Clash Verge，能用吗？**

关键词：`(?i)(karing|loon|bettbox|neko\s*box|fly\s*clash|clash\s*verge|clash\s*meta|clash\s*party|sparkle|sing-?box|v2raya)`

答：
你提到的这款不在本平台的支持范围内，IPv6 开关可能有兼容性问题，我们不保证能开成功。建议改用已经验证过的客户端：安卓用 V2rayNG 或 FlClash，Windows 用 V2rayN 或 FlClash，iOS 用小火箭 Shadowrocket 或 Clashmi。各软件 IPv6 开关位置：https://ipv6.wujiecloud.top/

---

## Q10
**问：教程页面打不开怎么办？**

关键词：`(打不开|进不去|404|访问不了|页面空白|加载失败)`

答：
先试备用域名 https://ipv6-guide.pages.dev/ 。主域名是 https://ipv6.wujiecloud.top/ ，两个指向同一个站点，内容完全一样。如果都打不开，可能是你本地网络或 DNS 的问题，换个网络或切换 DNS 再试，也可以直接到官网 https://wujiecloud.top/ 联系我们。

---

## Q11
**问：官网是多少，怎么联系客服？**

关键词：`(官网|客服|人工|联系|购买|续费|订阅|付款|支付|多少钱)`

答：
官网 https://wujiecloud.top/ 。购买、续费、订阅导入等问题请直接在群里 @ 管理员，或到官网联系在线客服。IPv6 教程：https://ipv6.wujiecloud.top/

---

## Q12
**问：帮助 / 菜单**

关键词：`(?i)^\s*(帮助|help|菜单|教程|ipv6|v6|开始|/start|/help)\s*$`

答：
📖 IPv6 开启教程 https://ipv6.wujiecloud.top/ ，官网 https://wujiecloud.top/ 。本平台只支持这两款软件：安卓用 V2rayNG 或 FlClash，Windows 用 V2rayN 或 FlClash，iOS 用小火箭 Shadowrocket 或 Clashmi，其他客户端暂不保证可用。回复关键词就能拿到对应设置路径：检测 / V2rayNG / V2rayN / FlClash / 小火箭 / Clashmi / 不生效 / 官网。

---

## 匹配顺序（照这个顺序配，命中即停）

1. Q9 不支持客户端 —— 必须最前，先吃掉 Clash Verge / Clash Meta / v2raya
2. Q3 V2rayNG —— `v2ray\s*ng`
3. Q4 V2rayN —— `v2ray\s*n(?!\s*g)`，负向断言防止抢走 V2rayNG
4. Q5 FlClash —— 必须在 Clashmi 之前
5. Q7 Clashmi
6. Q6 小火箭
7. Q1 IPv6 检测
8. Q10 打不开 —— 必须排在 Q11 之前，否则「官网打不开」会被官网那条抢走
9. Q8 不生效
10. Q11 官网客服
11. Q2 软件推荐
12. Q12 兜底 —— `^...$` 锚定整句

## 三个坑

- **`clash` 不能单独当关键词**，会同时命中 FlClash 和 Clashmi。
- **`v2ray\s*n` 会抢走 `v2rayng`**，所以 Q4 必须加 `(?!\s*g)`。
- **JS 不支持内联 `(?i)`**，用 Node 写 bot 要删掉它，改成 `new RegExp(pat, 'i')`。
