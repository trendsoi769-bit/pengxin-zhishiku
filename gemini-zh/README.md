# Gemini 桌面版修复记录（"isn't currently supported in your country"）

**日期**：2026-10-17
**版本**：Gemini 桌面版 `1.15.0`（Electron 套壳，加载 `https://gemini.google.com/app`）

**现象**：打开 Gemini 只看到营销落地页，正文里一行

```
Gemini isn't currently supported in your country. Stay tuned!
```

侧边栏、输入框全都没有 —— 等于完全用不了。而 10-14 时还是正常的聊天界面（登录态、Pro 账号、历史记录都在）。

```text
修复前：before-not-supported.png      修复后：after-working.png
```

---

## 一、定位过程

| 步骤 | 结论 |
|---|---|
| 查进程/日志 | 应用本身没崩：`%LOCALAPPDATA%\Google\Gemini\logs\gemini.log` 里 `did-finish-load: https://gemini.google.com/` 正常，`Crashpad\reports` 无 dump |
| 查登录态 | 账号没掉：`%APPDATA%\gemini\Network\Cookies` 里 `SID/HSID/SSID/APISID` 齐全且当天访问过 |
| 查网络 | Gemini 进程的连接全部指向 `127.0.0.1:23292`（Digilink Neo 的 mihomo 内核，`mode: global`） |
| 查内核 | 内核 API `127.0.0.1:23201` 显示 `GLOBAL` 选择器停在 **`02 美国`**，出口 IP `38.55.19.139`（洛杉矶，AS8796 FASTNET DATA，机房 IP） |

**对照实验（关键）**：同一个账号、同一份 profile，只换节点、只重启应用：

| GLOBAL 节点 | 出口 | 结果 |
|---|---|---|
| `02 美国` | 38.55.19.139 🇺🇸 洛杉矶（机房） | ❌ 提示不支持所在国家 |
| `日本 A` | 64.118.150.234 🇯🇵 东京 | ✅ 界面正常，可正常对话 |
| 再切回 `02 美国` | 同上 | ❌ 再次被拒（可复现） |
| 再切回 `日本 A` | 同上 | ✅ 恢复 |

→ 与应用、账号、Cookie 都无关，**是节点出口 IP 被 Google 判成"不支持的地区"**。

> ⚠️ 别用 `curl`/`Invoke-WebRequest` 抓页面来判断。同样的 URL、同样的节点、声明
> `Accept-Language: zh-CN`，两个节点返回的都是正常页面，**看不到那句提示** ——
> 这个"不支持地区"只对登录态会话出现，抓页面会误判成"网络没问题"。

> 背景：客户端当时处于降级状态 —— `yoo.cmcc.best` 的 SmartRoute 接口在 16:49–17:02
> 连续超时，只能吃缓存里的节点清单，于是选/停在了一个 Google 不认的节点上。

---

## 二、处理

在 Digilink Neo 里换节点：**不能停在 `02 美国`**。

> 🔁 本轮先换到 `日本 A`，页面恢复正常；但接着发现**只能打开、发消息和生图都被拒**，
> 最终落在 **`01 台湾 家宽`** 才彻底可用 —— 见下一节。
> 结论：节点要同时满足"地区被支持 + 是家宽出口"。

- 本次是通过内核 API（`PUT /proxies/GLOBAL`）切的，选择器已停在 `01 台湾 家宽` 并且稳定；
- **建议在客户端 UI 里再手动选一次并固定**，否则下次刷新节点清单/重启内核时可能被自动选回
  `02 美国`，问题复现。

一条命令自查当前出口：

```powershell
(Invoke-RestMethod 'https://ipinfo.io/json') | Select-Object ip, country, city, org
# 机房 IP（AS 是 hosting/VPS 商）比家宽更容易被判定；日本 A 实测可用
```

---

## 三、第二轮：能打开，但**发不出消息 / 生不了图**

**日期**：2026-10-17（同一天，页面能打开之后）

**现象**：页面、历史、图片库都正常，但输入任何内容回车后 —— 消息不发出，草稿被退回输入框，
左下角弹出 **`Something went wrong (1)`**。要它生图时，看起来就是"生图失败"。

```text
before-send-failed.png   （草稿退回 + Something went wrong）
after-image-ok.png       （换节点后，同一句生图请求成功出图）
```

**关键判据**：`Something went wrong` 这句话**不在** `app.asar` 里（整个包搜 0 次命中）
→ 它不是壳的报错，而是**网页自己的报错**，说明请求确实发出去了、被后端拒了。

**对照实验**（同一账号、同一份 profile，只换节点）：

| 节点 | 出口 IP / ASN | 页面能打开 | 发消息 / 生图 |
|---|---|---|---|
| `02 美国` | 38.55.19.139 · AS8796 FASTNET（IDC） | ❌ 提示不支持地区 | — |
| `日本 A` | 64.118.150.234 · AS138997 Eons（IDC） | ✅ | ❌ `Something went wrong` |
| `新加坡 A` | 89.167.172.40 · AS154602 BACK WAVES（IDC） | ✅ | ❌ 同样失败 |
| **`01 台湾 家宽`** | **1.170.253.91 · AS3462 中华电信 HiNet（家宽）** | ✅ | ✅ **文字聊天 + 生图都正常** |

补充排除项（都做了、都无效）：清空 `Cache` / `Code Cache` / `GPUCache` / `DawnCache` 后重开；
换模型档位；重启应用。浏览器里同样失败（用户确认），所以与 Electron 壳无关。

**结论**：Gemini 的**对话/生图接口只放行住宅（家宽）出口**，机房 IP 会被拒（返回错误，
前端只显示 `Something went wrong`）。而 **HTML 页面照常返回**，所以现象特别像"网络没问题"——
一打开就能看到自己的历史记录，但一发消息就失败。

**处理**：节点改成 **`01 台湾 家宽`**（现在就是这个状态），文字和生图都恢复正常。

> 顺带一个次要因素：模型下拉里如果是 **Flash-Lite**，它本身就不生图，要选 **Pro**（或当轮带生图能力的那档）。
> 这轮测到的模型代号会在 `Argon` / `Pro` / `Flash-Lite` 之间轮换，是 Google 的 A/B，不影响结论。

**自查一条命令**：

```powershell
(Invoke-RestMethod 'https://ipinfo.io/json') | Select-Object ip, country, city, org
# org 里出现 Data / Cloud / Hosting / VPS / IDC 之类 → 多半不行
# 出现 HiNet、Chunghwa、Comcast、NTT 这类运营商名 → 家宽，通常可用
```

---

## 四、界面语言（仍是英文，未改）

这次只修"能不能用"，界面语言保持英文。查证结论：

- Gemini **网页版**的界面语言取的是 **Google 账号的首选语言**（当前 `English (United States)`），不是 Windows/浏览器的语言（本机 Windows 是中文）；
- 下面这些试过都**无效**：`--lang=zh-CN`、`--accept-lang=zh-CN,zh`、改 Chromium 的 `intl` 预置
  （`%APPDATA%\gemini\Preferences` 里根本没有 `intl` 段，只有 `spellcheck`）；
- 应用内**没有**语言开关：`app.asar` 里的 `src/settings/settings.js` 不含任何 locale/language 逻辑；
- 该应用**拒绝带调试参数启动**（`--remote-debugging-port` 会被 security 模块直接拒绝，日志：
  `refusing to start — a debugging or network-override switch is present`），所以没法挂 DevTools 去改页面语言。

想变中文只有两条路：

1. **改账号语言**：`myaccount.google.com/language` → 首选语言改「中文（简体）」。
   代价是 Gmail / Google 搜索 / YouTube 等会**一起变中文**。
2. **保持英文界面**，在对话里要求"用中文回答"（模型本身一直是中文可用的）。

参考：Google 官方帮助（`gemini-language-help.txt`）写的是"网页版跟随浏览器/设备语言"，
但实测登录态下跟随的是账号首选语言。

---

## 五、顺带记录

- 桌面版 = Electron 套壳 + `https://gemini.google.com/app`；自带 `Alt+Space` 全局热键、开机自启、Omaha 更新检查（10-15 从 1.14.0 自动升到了 1.15.0）。
- 首次进入可能弹「Supercharge Gemini with Personal Intelligence」（要连接 Gmail/日历等）：选 **Use without content apps** 即可，不改变数据共享范围。
- 截图脚本：`launch-and-capture.ps1`（启动应用 + 按窗口句柄截当前窗口）、`screen-capture.ps1`（给定 HWND 截图）。
