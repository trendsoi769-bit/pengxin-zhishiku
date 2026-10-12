# CC Switch × VS Code 接入说明

本机环境：CC Switch v4.0.8（`%LOCALAPPDATA%\Programs\CC Switch`）、VS Code Claude Code 扩展 2.1.296。

## 一、接入原理

CC Switch **不直接管理 VS Code**。它的接入方式是：把当前供应商的配置写成
`C:\Users\15450\.claude\settings.json`；而 VS Code 的 Claude Code 扩展启动的
`claude.exe` 读的就是这一份文件。所以「接入」= 让两边共用同一份配置，不要在两处重复写。

```
CC Switch 数据库 (providers 表, app_type=claude)
        │  选中供应商时写入
        ▼
C:\Users\15450\.claude\settings.json   ←── env: BASE_URL / AUTH_TOKEN / MODEL
        │  启动时读取
        ▼
VS Code Claude Code 扩展 → resources\native-binary\claude.exe → DeepSeek 端点
```

## 二、本次实际改动

| # | 位置 | 改动 |
|---|---|---|
| 1 | CC Switch 数据库 `providers` 表（claude / DeepSeek） | `ANTHROPIC_MODEL`: `deepseek flash[1M]` → `deepseek-flash` |
| 2 | `C:\Users\15450\.claude\settings.json` | 同上（与 CC Switch 保持一致） |
| 3 | `%APPDATA%\Code\User\settings.json` | 新增 `"claudeCode.disableLoginPrompt": true` |
| 4 | `backup-<时间戳>\` | 改动前的全部原文件备份 |

第 1 条是必须修的 Bug：`deepseek flash[1M]` 这个名字带了空格和方括号，
DeepSeek 的 Anthropic 兼容端点对它返回 **HTTP 400**，会让每个新会话直接失败。

## 三、当前生效配置

| 项目 | 值 |
|---|---|
| `ANTHROPIC_BASE_URL` | `https://api.deepseek.com/anthropic` |
| `ANTHROPIC_MODEL`（主力） | `deepseek-flash` |
| Sonnet / Opus 档位 | `deepseek-v4-pro` |
| Haiku 档位 | `deepseek-flash` |
| 鉴权 | `ANTHROPIC_AUTH_TOKEN`（`Authorization: Bearer`，实测可用） |

DeepSeek 端点当前只认两个模型名：`deepseek-flash`、`deepseek-v4-pro`。

## 四、切换供应商后怎么让它生效

1. 在 CC Switch 里点选目标供应商（它会重写 `~/.claude/settings.json`）。
2. 回到 VS Code：`Ctrl+Shift+P` → **Developer: Reload Window**；或者干脆关掉当前 Claude 标签、开一个**新会话**。
3. 注意：**已经开着的会话不会换模型**。每个 `claude.exe` 进程在启动那一刻就把 env 固定下来了，
   旧进程必须退出才会用上新配置。

日常建议：每次在 CC Switch 切换后，用 `check-cc-switch-vscode.ps1` 体检一次（见下），
它会真的打一次请求，而不是只看配置文件。

## 五、排错对照表

| 现象 | 原因 / 处理 |
|---|---|
| stderr 出现 `[claude-code:unrecognized_model]` | 只是 CLI 不认识非 Anthropic 模型名的提示，**不影响使用**（实测请求成功返回 OK） |
| 请求返回 400 | 模型名不在 DeepSeek 列表里 → 在 CC Switch 里改该供应商的 `ANTHROPIC_MODEL` |
| 请求返回 401 | API Key 失效 → 在 CC Switch 里更新该供应商的 `ANTHROPIC_AUTH_TOKEN` |
| 扩展里被要求登录 Anthropic 账号 | 检查 `claudeCode.disableLoginPrompt` 是否为 `true` |
| 改了 CC Switch 但 VS Code 行为没变 | 旧会话进程还活着 → 关掉所有 Claude 会话/重载窗口 |
| 费用数字对不上 | 第三方供应商下 `claude` 的成本估算仍按官方价算，不准；以 CC Switch 的用量统计为准 |

## 六、一键体检

本机执行策略是默认的 `Restricted`，`.ps1` 不能直接双击/直接 `&` 运行，要用 `-ExecutionPolicy Bypass`：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\check-cc-switch-vscode.ps1
```

（脚本文件必须保持 **UTF-8 with BOM**：本机 Windows PowerShell 5.1 对无 BOM 的 `.ps1`
会按 ANSI 解码，脚本里的中文会把字符串引号撑破而报语法错误。）

检查项：配置文件完整性 → VS Code 登录提示设置 → **真实打一次 API 请求**（`max_tokens=1`）→
残留旧进程提醒。加 `-SkipApiProbe` 可跳过联网那一步。

## 七、回滚

把 `backup-<时间戳>\` 里的文件复制回原位，然后重启 CC Switch / 重载 VS Code 即可：

```powershell
Copy-Item .\backup-20261011-221654\claude-settings.json "$env:USERPROFILE\.claude\settings.json" -Force
Copy-Item .\backup-20261011-221654\vscode-user-settings.json "$env:APPDATA\Code\User\settings.json" -Force
Copy-Item .\backup-20261011-221654\cc-switch.db "$env:USERPROFILE\.cc-switch\cc-switch.db" -Force
```

（数据库回滚前需先退出 CC Switch。）

## 八、附录：VS Code 界面语言切成简体中文（已配置并验证）

### 配置文件在哪（这是最大的坑）

**正确位置：`C:\Users\15450\.vscode\argv.json`**
**错误位置：`%APPDATA%\Code\User\argv.json`** —— 放这里**完全不会被读取**。

依据是 VS Code 自己的源码（`out\mainImpl.js`）：

```js
get argvResource(){ let n=VSCODE_PORTABLE;
  return n ? file(U(n,"argv.json")) : pe(this.userHome, this.productService.dataFolderName, "argv.json") }
```

`userHome` = 用户主目录，`dataFolderName` = `.vscode`，所以路径是 `~\.vscode\argv.json`。
（`%APPDATA%\Code\User\` 放的是 `settings.json`、`keybindings.json`、`globalStorage\` 等，不含 argv.json。）

```jsonc
{
  "enable-crash-reporter": true,
  "crash-reporter-id": "1f7be552-6565-4ca5-b536-1eb8c82c021a",
  "locale": "zh-cn"     // 简体中文；改回 "en" 就是英文
}
```

- 语言包 `ms-ceintl.vscode-language-pack-zh-hans` 已安装，且已是 Marketplace 最新版 `1.131.2026090407`
  （不存在与 VS Code 1.141 对齐的更高版本；`engines.vscode: ^1.131.0` 允许 1.141，所以版本不是问题）
- **必须整个退出 VS Code 再启动**，`Developer: Reload Window` 不够（显示语言在启动时就固定了）
- 改动前的原文件备份：`backup-20261011-221654\vscode-dotvscode-argv.json.ORIGINAL`
- 验证方式：`%APPDATA%\Code\clp\<hash>.zh-cn` 缓存的写入时间会更新为最新一次启动的时间

### 排查过程中踩到的两个坑

1. **`locale` 被显式锁成英文**：本次界面是英文，根因是 `argv.json` 里写着 `"locale": "en"`（当天 15:20 被改过）。
   系统语言是 zh-CN、语言包也装着，但**显式 `locale` 的优先级最高**，所以一直是英文。
   （佐证：`clp` 里存在 10/10 的 `.zh-cn` 缓存 —— 说明改成 en 之前本来就是中文。）

2. **从 DSH 的 shell 启动 VS Code 会静默失败**：环境变量 `ELECTRON_RUN_AS_NODE=1` 会从
   DeepSeek Harness（它本身是 Electron 应用）继承下来。带着它启动 `Code.exe`，Electron 会退化成
   纯 Node 进程：无数参数时立刻以 `ExitCode=0` 退出（看起来像"启动失败但没报错"），带参数时由
   Node 的参数解析器报 `bad option: --xxx`。启动前必须清掉：

   ```powershell
   Remove-Item Env:\ELECTRON_RUN_AS_NODE
   Start-Process "$env:LOCALAPPDATA\Programs\Microsoft VS Code\Code.exe"
   ```

### 已知残留英文（正常）

**扩展自带**的界面文案由扩展自己的本地化包决定，不受 VS Code 语言包覆盖。
例如欢迎页里 Copilot Chat 贡献的 `Get started...` 仍是英文。

### 验证截图

`vscode-zh-printwindow.png` —— 用 `PrintWindow(..., PW_RENDERFULLCONTENT)` 抓取的窗口自身渲染结果
（被其他窗口遮挡时也能抓到真实界面，不依赖窗口是否在最前面）。
