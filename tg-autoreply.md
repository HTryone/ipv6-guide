TG 自动回复 · 纯文字版（一大段，直接复制粘贴）

────────────────────────────
关键词（正则表达式 · 按优先级从上到下匹配，命中即停）
────────────────────────────

【优先级 1】暂不支持的客户端
(?i)(karing|loon|bettbox|neko\s*box|fly\s*clash|clash\s*verge|clash\s*meta|clash\s*party|sparkle|sing-?box|v2raya)

【优先级 2】V2ray 系列
(?i)v2ray\s*(ng|n)

【优先级 3】FlClash
(?i)fl\s*clash

【优先级 4】Clashmi
(?i)clash\s*mi

【优先级 5】iOS 小火箭
(?i)(shadow\s*rocket|小火箭)

【优先级 6】IPv6 检测
(?i)(ipleak|not\s*reachable|检测|测试|(v6|ipv6).{0,6}(怎么开|怎么设置|如何开|如何设置|怎么开启|如何开启|开不了|打不开)|(有没有|支持).{0,3}v6)

【优先级 7】设置了不生效 / 兼容性
(不生效|没生效|没用|不行|没效果|不成功|兼容|连不上|用不了|失败|还是不行)

【优先级 8】软件推荐
(软件|客户端|用什么|用哪个|推荐|哪个好|下载|支持什么|支持哪些)

【优先级 9】官网 / 人工
(官网|客服|人工|联系|购买|续费|订阅|付款|支付|多少钱)

【优先级 10】总入口（兜底）
(?i)^\s*(帮助|help|菜单|教程|ipv6|v6|开始|/start|/help)\s*$

────────────────────────────
正则说明（重要，别踩坑）
────────────────────────────

1. 必须按优先级顺序匹配，命中即停。
   「clash」是万能陷阱词：FlClash、Clashmi、Clash Verge、Clash Meta 全都含 clash。
   所以「暂不支持」必须排最前，先吃掉 Clash Verge / Clash Meta，再让 fl\s*clash、clash\s*mi 匹配自己的。

2. 不要单独用 clash 当关键词。
   (?i)clash 会把 FlClash 和 Clashmi 一起命中，用户问什么都会收到同一条回复。

3. 不要单独用 v2 当关键词。
   v2 会命中 v2raya（不在支持范围），所以用 v2ray\s*(ng|n) 精确到两款。

4. 中文不要加 \b。
   \b 是 ASCII 词边界，包中文会匹配异常。中文直接写词就行。

5. (?i) 是大小写不敏感开关。
   Python / Go / PHP / PCRE 直接写在开头即可；
   JavaScript 不支持内联 (?i)，要删掉它，改用 /i 标志（new RegExp(pat, 'i')）。

6. 空白要允许。
   用户常打成「fl clash」「v2ray ng」「shadow rocket」，
   所以统一用 \s* 而不是直接连写，同时也能匹配连写的 flclash、v2rayng。

7. 兜底正则用 ^\s*...\s*$ 锚定整句。
   不锚定的话「帮助」会命中「这个帮助不大」这类闲聊。

8. 如果机器人只支持纯关键词、不支持正则，
   就把每个正则里的 | 拆开，逐个录成独立关键词；
   顺序仍要保证「暂不支持」那一组排最前。

9. 检测规则里单独放了「检测」「测试」两个裸词，
   因为它们很少出现在闲聊里；同时用 (v6|ipv6).{0,6}(怎么开|如何开|...) 兜住「v6怎么开」这类问法。

────────────────────────────
回复内容
────────────────────────────

📖 IPv6 开启教程（图文）：https://ipv6.wujiecloud.top/ ，官网：https://wujiecloud.top/ 。本平台目前只支持这两款软件：安卓用 V2rayNG 或 FlClash，Windows 用 V2rayN 或 FlClash，iOS 用小火箭 Shadowrocket 或 Clashmi，其他客户端暂不保证可用。开之前先确认你的网络真的有 IPv6：断开所有代理，打开 https://ipleak.net/ ，如果能看到两条 IP、其中一条是 2a05:d014:1f70:b000:... 这种一长串地址，说明本地有 IPv6，可以继续；如果显示 IPv6 test not reachable. (error)，说明本地没有 IPv6，开了也没用，需要先检查运营商或路由器（路由器要开启 IPv6，部分光猫需要改桥接）。

开启位置分别是：安卓 V2rayNG 在「设置 → VPN 设置」，打开「启用 IPv6」和「IPv6 优先」；Windows V2rayN 在「设置 → 参数设置 → TUN 模式设置」启用 IPv6，注意必须用 TUN 模式才生效；FlClash 在「工具 → 常规 → 内核」打开「IPv6」，安卓和 Windows 路径一样；iOS 小火箭在「配置 → 本地文件右侧的 ① → 通用」，打开「启用 IPv6」、关闭「IPv6 优先」，注意是开一个关一个，两个都开容易出问题；Clashmi 在「核心设置」打开「IPv6 启用」，iOS 和安卓路径相同。改完一定要彻底退出软件再重新打开，后台也要划掉，然后重新测试。如果按教程设置后 IPv6 还是不生效，多半是客户端和本机系统或节点存在兼容性问题，这种情况反复调参数往往没用，换一款软件通常更快解决：安卓在 V2rayNG 和 FlClash 之间互换，Windows 在 V2rayN 和 FlClash 之间互换，iOS 在小火箭和 Clashmi 之间互换，注意先彻底退出原软件、装好另一款、重新导入订阅，再按教程开启 IPv6 测一次，千万不要两个客户端同时开着，会抢 TUN 或 VPN 造成冲突。两款都试过还是不行，或者有购买、续费、订阅导入的问题，直接到官网 https://wujiecloud.top/ 联系在线客服，或在群里 @ 管理员。

────────────────────────────
备用域名（教程打不开时用这个）
────────────────────────────
官网：https://wujiecloud.top/
IPv6 教程：https://ipv6.wujiecloud.top/
教程备用（Cloudflare 默认域名）：https://ipv6-guide.pages.dev/
IPv6 检测：https://ipleak.net/
