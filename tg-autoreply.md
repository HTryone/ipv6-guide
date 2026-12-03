# TG 自动回复文案 · 代理软件开启 IPv6

> 配套页面：<https://ipv6.wujiecloud.top/> ｜ 官网：<https://wujiecloud.top/>
> 用法：把「关键词」填进机器人/群管的关键词回复列表，「回复内容」原样粘进去。多条回复用 `---` 分隔。
> 占位符：`{官网}` = https://wujiecloud.top/ ，`{教程}` = https://ipv6.wujiecloud.top/ ，`{长图}` = https://ipv6.wujiecloud.top/ipv6-guide.png

---

## 一、总入口 / 兜底

**关键词**：`帮助` `help` `菜单` `怎么用` `教程` `IPv6` `ipv6` `V6` `v6` `IPV6`

**回复内容**：

```
📖 IPv6 开启教程（图文 + 长图）
{教程}

本平台目前支持两款软件：
· 安卓 → V2rayNG 或 FlClash
· Windows → V2rayN 或 FlClash
· iOS → 小火箭（Shadowrocket）或 Clashmi

直接回复数字或关键词，我会把对应的设置路径发给你：
1️⃣ IPv6 检测方法
2️⃣ 安卓 V2rayNG
3️⃣ 安卓 / Windows FlClash
4️⃣ Windows V2rayN
5️⃣ iOS 小火箭
6️⃣ iOS Clashmi
7️⃣ 设置了还是不生效

官网：{官网}
```

---

## 二、IPv6 检测

**关键词**：`检测` `测试` `v6检测` `ipv6检测` `怎么看v6` `有没有v6` `ipleak` `IPv6 test not reachable`

**回复内容**：

```
🔍 先确认你的网络到底有没有 IPv6

1. 断开代理（关掉所有代理软件或系统代理）
2. 打开 https://ipleak.net/
3. 看结果：

✅ 有两条 IP，其中一条是 2a05:d014:1f70:b000:... 这种一长串地址
   → 本地有 IPv6，可以继续开启

❌ 显示 IPv6 test not reachable. (error)
   → 本地没有 IPv6，开了也没用，请先检查运营商或路由器
     （路由器需开启 IPv6 / 部分光猫要改成桥接）

完整教程：{教程}
```

---

## 三、软件推荐（用户问「用什么软件」）

**关键词**：`软件` `客户端` `用什么` `推荐` `哪个好` `app` `下载` `支持什么`

**回复内容**：

```
📱 本平台目前只支持这两款，其他客户端暂不保证可用

· 安卓：V2rayNG（V2ray 系列）或 FlClash
· Windows：V2rayN（V2ray 系列）或 FlClash
· iOS：小火箭 Shadowrocket 或 Clashmi

推荐组合：
安卓首选 V2rayNG，需要规则分流再用 FlClash
Windows 首选 V2rayN，界面更简单
iOS 首选小火箭，稳定性最好

各软件 IPv6 开关位置：{教程}
官网：{官网}
```

---

## 四、V2ray 系列（V2rayNG / V2rayN）

**关键词**：`v2` `V2` `v2ray` `v2rayng` `v2rayn` `V2rayNG` `V2rayN` `2`

**回复内容**：

```
🟦 V2ray 系列开启 IPv6

▸ 安卓 V2rayNG
  设置 → VPN 设置 → 打开「启用 IPv6」+「IPv6 优先」

▸ Windows V2rayN
  设置 → 参数设置 → TUN 模式设置 → 启用 IPv6
  注意：必须使用 TUN 模式才会生效

改完请彻底退出软件再重新打开。

图文教程：{教程}
```

---

## 五、FlClash

**关键词**：`flclash` `FlClash` `fl` `clash` `3`

**回复内容**：

```
🟩 FlClash 开启 IPv6

工具 → 常规 → 内核 → 打开「IPv6」

安卓和 Windows 路径一样。
改完请彻底退出软件再重新打开，然后重新测试。

图文教程：{教程}
```

---

## 六、iOS 小火箭

**关键词**：`小火箭` `shadowrocket` `Shadowrocket` `sr` `SR` `5`

**回复内容**：

```
🚀 小火箭 Shadowrocket 开启 IPv6

配置 → 本地文件右侧的 ① → 通用
· 打开「启用 IPv6」
· 关闭「IPv6 优先」

注意是「开一个、关一个」，两个都开反而容易出问题。
改完请划掉后台重新打开小火箭。

图文教程：{教程}
```

---

## 七、Clashmi

**关键词**：`clashmi` `Clashmi` `ClashMi` `6`

**回复内容**：

```
🔷 Clashmi 开启 IPv6

核心设置 → 打开「IPv6 启用」

iOS 和安卓路径相同。
改完请彻底退出软件再重新打开。

图文教程：{教程}
```

---

## 八、设置了还是不生效 / 兼容性问题

**关键词**：`不生效` `没用` `不行` `还是不行` `兼容` `连不上` `7`

**回复内容**：

```
💡 设置了 IPv6 还是不行？先换一款软件试试

部分软件和本机系统 / 节点存在兼容性问题，这种情况反复调参数往往没用，
换一款软件通常更快解决：

· 安卓：V2rayNG ↔ FlClash 互换
· Windows：V2rayN ↔ FlClash 互换
· iOS：小火箭 ↔ Clashmi 互换

操作要点：
1. 先彻底退出原软件（后台也要划掉）
2. 安装另一款，重新导入订阅
3. 按教程开启 IPv6 后再测一次

⚠️ 不要两个客户端同时开着，会抢 TUN / VPN 造成冲突。

两款都不行请联系我们：{官网}
```

---

## 九、其他客户端（暂不支持）

**关键词**：`karing` `Karing` `loon` `Loon` `bettbox` `Bettbox` `nekobox` `NekoBox` `flyclash` `FlyClash` `clash verge` `Clash Verge` `clash meta` `Clash Meta` `clash party` `sparkle` `v2raya` `singbox` `sing-box`

**回复内容**：

```
⚠️ 该客户端本平台暂不支持

你提到的软件目前不在我们的支持范围内，IPv6 开关可能有兼容性问题，
建议改用以下客户端，设置路径我们已经验证过：

· 安卓：V2rayNG 或 FlClash
· Windows：V2rayN 或 FlClash
· iOS：小火箭 Shadowrocket 或 Clashmi

各软件 IPv6 开启位置：{教程}
```

---

## 十、官网 / 人工

**关键词**：`官网` `客服` `人工` `联系` `购买` `续费` `订阅`

**回复内容**：

```
🌐 官网：{官网}

购买、续费、订阅导入等问题请直接在群里 @ 管理员，
或到官网联系在线客服。

IPv6 相关教程：{教程}
```

---

## 附：关键词总表（便于批量录入）

| 主题 | 关键词 |
|---|---|
| 总入口 | 帮助 / help / 菜单 / 怎么用 / 教程 / IPv6 / ipv6 / V6 / v6 / 1 |
| IPv6 检测 | 检测 / 测试 / v6检测 / ipv6检测 / 有没有v6 / ipleak / not reachable |
| 软件推荐 | 软件 / 客户端 / 用什么 / 推荐 / 哪个好 / app / 下载 / 支持什么 |
| V2ray 系列 | v2 / v2ray / v2rayng / v2rayn / 2 |
| FlClash | flclash / fl / clash / 3 |
| 小火箭 | 小火箭 / shadowrocket / sr / 5 |
| Clashmi | clashmi / 6 |
| 不生效 | 不生效 / 没用 / 不行 / 兼容 / 连不上 / 7 |
| 不支持客户端 | karing / loon / bettbox / nekobox / flyclash / clash verge / clash meta / clash party / sparkle / singbox |
| 官网人工 | 官网 / 客服 / 人工 / 联系 / 购买 / 续费 / 订阅 |

> 建议：关键词不区分大小写匹配；「clash」只挂到 FlClash 上，否则会和 Clash Verge 等冲突。
