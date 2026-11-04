# DSH 工作区

本机（Windows 10 · Intel x64）AI 工具链的**配置记录与排错手册**。

这里不是代码项目，而是一份"以后出问题能照着查"的知识库：每个目录对应一次真实的
环境搭建过程，**记录了踩过的坑、根因和验证方式**，而不是只写"怎么做"。

> 📌 所有内容基于本机实测（2026-10-11 ~ 10-12）。凡标注"实测""验证"的结论都有原始输出支撑。

---

## 目录结构

| 目录 | 内容 | 解决什么问题 |
|---|---|---|
| [`cc-switch-vscode/`](cc-switch-vscode/README.md) | CC Switch × VS Code 接入说明 + 体检脚本 `check-cc-switch-vscode.ps1` | 让 VS Code 的 Claude Code 扩展走 DeepSeek 端点，而不是 Anthropic 官方 |
| [`git-bash-fix/`](git-bash-fix/README.md) | 桌面 Git Bash 图标修复记录（Git 2.56 的 `mingw64` → `ucrt64` 路径变更）+ 快捷方式扫描/修复脚本 | 桌面 Git Bash 图标变成空白纸图标 |
| [`workbuddy-dsh/`](workbuddy-dsh/安装记录.md) | DSH × WorkBuddy Connect 插件安装记录 | 给 DeepSeek Harness 接入 WorkBuddy AI 的模型分组 |
| [`gemini-zh/`](gemini-zh/README.md) | Gemini 桌面版报「isn't currently supported in your country」的排查与修复 + 截图脚本 | 代理节点被 Google 判定为不支持地区，Gemini 只剩落地页 |
| [`thesis-cruise-pss/`](thesis-cruise-pss/README.md) | 唐依璠硕士论文分析（游船产品服务系统视角下的文化体验设计）+ 还原全文 + 提取脚本 | 把一份字体映射损坏的扫描版 CNKI 论文变成可检索文本并梳理其逻辑脉络 |
| [`lit-cruise-6/`](lit-cruise-6/README.md) | 游船设计六篇文献分析（场所记忆 / 文化基因 AHP / 视觉认知 / 在地文化 / 自动泊船 / 晚明文人审美） | 提炼六篇文献重点，并串联成一条完整的游船设计方法链 |
| [`ASD儿童康复产品设计/`](ASD儿童康复产品设计/README.md) | ASD 儿童康复产品设计 15 篇文献分析（AHP 权重 / 联觉 / 视觉提示 / 教育戏剧 / 实体交互 / 眼动 ERP）+ 全文 + CAJ 转换器 | 为毕业设计建立需求权重依据与八步全链路设计流程，同时给出知网 CAJ/KDH 的可用转换方案 |
| [`check-git-setup.ps1`](check-git-setup.ps1) | Git / Git Bash / VS Code 集成健康自检 | 一条命令确认这套 Git 环境是否还正常 |
| `README.md` | 本文件 | 仓库总览 + 本机 Git / VS Code 环境配置 |

### 一键自检

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\check-git-setup.ps1
```

检查 6 项：Git 本体与架构 → VS Code `git.path` 配置 → 提交身份 → 仓库与远端同步 →
**密钥防护**（确认敏感文件仍被忽略）→ Git Bash 运行环境。加 `-NoNetwork` 可跳过联网检查。

> 和 `cc-switch-vscode/check-cc-switch-vscode.ps1` 一样，本机执行策略是 `Restricted`，
> 必须带 `-ExecutionPolicy Bypass`；且 `.ps1` 文件本身要保持 **UTF-8 with BOM**（见坑 5）。

---

## 一、本机 Git 与 VS Code 环境

这部分是为解决"VS Code 里 Git 用不了"而完整配置的，**已全部验证通过**。

### 1.1 Git for Windows

| 项目 | 值 |
|---|---|
| 版本 | **2.56.0.windows.2**（x64） |
| 安装位置 | `C:\Users\15450\AppData\Local\Programs\Git` |
| 安装方式 | **仅当前用户**（`PrivilegesRequired=none`，无需管理员） |
| 安装包校验 | SHA256 `52188F91…6592D60F6`，数字签名者 `CN=Johannes Schindelin`（**Valid**） |

**怎么打开 Git Bash：**

- **推荐**：桌面上的 **Git Bash** 快捷方式（参数 `--cd-to-home`）
- 或 `Win+R` 输入 `git-bash`
- 开始菜单 → Git Bash

> 🔧 **2026-10-14 修复**：该快捷方式（桌面 + 开始菜单）的**图标路径**原本指向
> `…\Git\mingw64\share\git\git-for-windows.ico`，而 2.56 的安装布局已改名为 **`ucrt64`**，
> 文件不存在 → 图标显示成**空白纸**。已改指到 `ucrt64` 下的真实文件并验证（详见
> [`git-bash-fix/README.md`](git-bash-fix/README.md)）。功能一直是正常的，坏的只有图标。

> ⚠️ 在 CMD / PowerShell 里敲 `bash` 命中的是 `C:\Windows\system32\bash.exe`（**WSL 的 bash**），
> 不是 Git 的 bash。要进 Git Bash 请用上面的方式。

### 1.2 Git 全局配置

```ini
# C:\Users\15450\.gitconfig
[user]
	name = trendsoi769
	email = trendsoi769@gmail.com
[init]
	defaultBranch = main
[core]
	quotepath = false      # 中文文件名不再显示成 \345\256\211 这种八进制转义
	autocrlf = true        # 检出用 CRLF、提交存 LF，避免跨机器 diff 噪音
[pull]
	rebase = false         # 上游分叉时默认走合并，不弹警告
[push]
	autoSetupRemote = true # 推送新分支不必再写 -u
[http "https://github.com/"]
	proxy = http://127.0.0.1:23292  # 只给 GitHub 挂本机代理，直连 TLS 会被重置（见坑 6）
```

系统级还配有 `[credential] helper = manager`（Git Credential Manager），
凭据由 GCM 托管，**不需要手动存密码**。

> 上面那条 `http.https://github.com/.proxy` 是 2026-10-19 才加的。**不配它 `git push`
> 会被 RST 打断**（凭据没问题、SSH 也通，纯粹是出站 TLS 被重置）——
> 根因、验证方法与撤销方式见下方 **坑 6**。

### 1.3 VS Code 配置（`%APPDATA%\Code\User\settings.json`）

| 配置项 | 值 | 作用 |
|---|---|---|
| `terminal.integrated.defaultProfile.windows` | `Git Bash` | 打开终端直接进 Git Bash |
| `terminal.integrated.profiles.windows` | Git Bash / Command Prompt / PowerShell | 三个终端都保留，下拉可切 |
| `git.path` | `…\Programs\Git\cmd\git.exe` | **绝对路径**（见下方陷阱） |
| `git.autofetch` / `autoStash` / `enableSmartCommit` | `true` | 后台抓取、自动暂存、直接提交全部改动 |
| `git.confirmSync` | `false` | 点同步不弹确认框 |
| `git.openRepositoryInParentFolders` | `always` | 子目录里也能看到父目录的仓库 |
| `git.mergeEditor` | `true` | 冲突时显示"采用当前/传入"按钮，不用手改 `<<<<<<<` |
| `merge-conflict.codeLens` / `decorators` | `true` | 冲突位置高亮 + 顶部快捷操作 |
| `claudeCode.disableLoginPrompt` | `true` | 第三方供应商下不提示登录 Anthropic 账号 |

---

## 二、踩过的坑（重点）

这几条都是**实际卡住过**的，根因不直观，记下来备用。

### 坑 1：git.path 不支持 ${env:...} 变量 ⭐

```jsonc
// ❌ 这样写 VS Code 永远找不到 Git，面板一直提示"下载适用于 Windows 的 Git"
"git.path": "${env:LOCALAPPDATA}\\Programs\\Git\\cmd\\git.exe"

// ✅ 必须写绝对路径
"git.path": "C:\\Users\\15450\\AppData\\Local\\Programs\\Git\\cmd\\git.exe"
```

VS Code 的 Git 扩展**不会展开变量**，它拿字面量当路径去 spawn 子进程。日志里的原话：

```
正在验证在以下位置找到的 git: "${env:LOCALAPPDATA}\Programs\Git\cmd\git.exe"
Unable to find git on the PATH: ... Error: spawn ... ENOENT
[main] Failed to create model: Error: Git installation not found.
```

> 对照记：`${env:...}` 在 `terminal.integrated.profiles` 里**是有效的**（终端层面会展开），
> 只有 `git.path` 这类"直接当可执行文件路径"的配置项不吃这套。两个地方行为不一致，最容易踩。

**怎么自查**：`Ctrl+Shift+P` → `Developer: Show Logs` → 选 `Git`，看它到底在 spawn 哪个路径。

### 坑 2：下错了 CPU 架构 —— 选 x64，不要 arm64

ARM64 安装包在 Intel/AMD 机器上会直接弹：

> This program does not support the version of Windows your computer is running.

同一台机器上还可能躺着其他下错的 arm64 包（例如 `blender-*-windows-arm64.msi`），
**下载时认准 `x64` / `64-bit`**。

**怎么查本机架构**：

```powershell
$env:PROCESSOR_ARCHITECTURE      # AMD64 = x64；ARM64 = ARM
```

### 坑 3：settings.json 报"文件被压缩、无法原子替换"（Win32 1175）

VS Code 正在运行时编辑 `%APPDATA%\Code\User\settings.json`，外部工具做**原子替换**会失败：

```
ReplaceFileW EIO (Win32 1175): ...\settings.json
```

**绕过方式**：不要用"写临时文件再 rename"的方式，改为**直接覆盖原文件内容**（in-place write）即可。
另外 VS Code 打开着也没关系 —— 它会自动重载外部改动的设置。

### 坑 4：从 DSH 的 shell 启动 VS Code 会静默失败

DeepSeek Harness 本身是 Electron 应用，会把 `ELECTRON_RUN_AS_NODE=1` 传给子进程。
带着它启动 `Code.exe`，Electron 退化成纯 Node：**无参数时立刻以 ExitCode=0 退出**
（看起来像"启动失败但没报错"），带参数时报 `bad option: --xxx`。

```powershell
Remove-Item Env:\ELECTRON_RUN_AS_NODE          # 启动前必须清掉
Start-Process "$env:LOCALAPPDATA\Programs\Microsoft VS Code\Code.exe"
```

### 坑 5：.ps1 脚本必须存成 UTF-8 **with BOM**

本机 Windows PowerShell 5.1 对无 BOM 的 `.ps1` 会按 ANSI(GBK) 解码，
脚本里的中文会把字符串引号撑破，报莫名其妙的语法错误。

**怎么验证**：

```powershell
$b = [IO.File]::ReadAllBytes('.\check-cc-switch-vscode.ps1')
($b[0..2] | ForEach-Object { $_.ToString('X2') }) -join ' '   # 应为 EF BB BF
```

### 坑 6：端口能连、却推不上去 —— GitHub 的 TLS 被重置

`github.com:443` 能完成 TCP 握手，但任何 git 网络操作都失败：

```
fatal: unable to access 'https://github.com/trendsoi769-bit/-2.git/':
        Recv failure: Connection was reset
```

三个常见误判先排除掉：

| 怀疑对象 | 实测 | 结论 |
|---|---|---|
| 凭据失效 | 凭据管理器里有 `git:https://github.com`，GCM 能取到 token | ✅ 凭据是好的 |
| 只封了 22 端口 | `ssh.github.com:443` 能连上，返回 `Permission denied (publickey)` | ✅ SSH 通道也通 |
| 仓库/账号问题 | 同一仓库、同一 token **走代理立刻成功** | ❌ 与仓库无关 |

**根因**：出站 TLS 被重置（RST）—— 握手看似成功，请求发不出去。这和仓库早前记的
"GitHub 443 封锁"是同一件事，区别只是这次找到了稳定绕法。

**解决**：只给 `https://github.com` 挂本机代理（mihomo / dln 的混合端口 `23292`），
不动全局 `http.proxy`、也不碰 `credential.helper`：

```powershell
git config --global http.https://github.com/.proxy http://127.0.0.1:23292

# 先只读探测，确认通了再推
git -c http.proxy=http://127.0.0.1:23292 ls-remote origin -h refs/heads/main
```

VS Code 的源代码管理调的是同一个 `git.exe`、读同一份 `~/.gitconfig`，
**配完在 VS Code 里点「同步更改」直接可用**，不用改 VS Code 设置。

- **撤销**：`git config --global --unset http.https://github.com/.proxy`
- **前提**：代理必须在跑。代理关掉后报 `Connection refused`，别误判成账号/仓库问题。
- **别图省事**：不要用 `git config --global http.proxy`（全局代理），会把不在代理规则里的站点一起拖慢。

**备用通道（完全不依赖代理）**：把 `~/.ssh/id_ed25519.pub` 授权到 GitHub
（<https://github.com/settings/ssh/new>），再把远端换成 SSH：

```bash
git remote set-url origin git@github.com:trendsoi769-bit/-2.git
```

`~/.ssh/config` 已经把 `github.com` 指向 `ssh.github.com:443`（22 端口常被墙，443 通），
所以这条路不依赖代理，也不受上面的 RST 影响。

---

## 三、Git 使用速查

### 日常（VS Code 里点按钮即可）

1. 改文件 → 左侧 **源代码管理** 面板出现改动
2. 写提交信息 → 点 **✓ 提交**
3. 点 **同步更改**（或状态栏的 ↻）推送

### 命令行

```bash
git status                 # 看当前状态
git add -A                 # 暂存全部改动
git commit -m "说明"        # 提交
git push                   # 推送（已配 autoSetupRemote，不用写 -u）
git log --oneline --graph  # 看历史
git pull                   # 拉取远端
```

### 遇到分叉（本地和远端各有提交）

```bash
git pull --no-rebase       # 合并（本仓库已默认这个行为）
# 有冲突就用 VS Code 的合并编辑器点按钮解决，然后：
git add -A && git commit
```

---

## 四、🔒 安全须知（重要）

### 本仓库**不含**任何密钥

`.gitignore` 明确排除了以下内容，**请勿删除这些规则**：

```gitignore
cc-switch-vscode/backup-*/    # 含真实 API Key 的文件备份
backup-*/
*.db  *.sqlite  *.sqlite3   # CC Switch 数据库内含各供应商密钥
.env  .env.*
*.pem  *.key  *.pfx
id_rsa*  id_ed25519*
.git-credentials
```

`cc-switch-vscode/backup-20261011-221654/` 目录里有：

- `claude-settings.json` —— 含**真实的 DeepSeek API Key**（`ANTHROPIC_AUTH_TOKEN`）
- `cc-switch.db` —— 225 KB SQLite 数据库，内含**全部供应商凭据**

**这些文件只能留在本机，绝不能提交。** 一旦进入 Git 历史，即使事后删除也永远留在历史里，
想彻底清除必须重写整个仓库历史。

### 放新文件前的自查

`.gitignore` 能挡住上面列出的**类型**，但挡不住"一个新命名的密钥文件"。放之前扫一遍：

```bash
git add -A
git diff --cached | Select-String -Pattern 'sk-[A-Za-z0-9]{20,}|ghp_[A-Za-z0-9]{25,}|PRIVATE KEY'
git commit -m "说明"
```

---

## 五、排错索引

| 现象 | 去哪里看 |
|---|---|
| VS Code 提示"下载适用于 Windows 的 Git" | 坑 1（`git.path` 变量陷阱） |
| VS Code 终端打开是 WSL / 弹窗要装 WSL | 设置里的 `terminal.integrated.profiles.windows`，WSL 已移除 |
| 安装包报"不支持当前 Windows 版本" | 坑 2（架构选错） |
| 改 `settings.json` 报 Win32 1175 | 坑 3（原子替换失败） |
| 从 DSH 启动 VS Code 没反应 | 坑 4（`ELECTRON_RUN_AS_NODE`） |
| `git push`/`ls-remote` 报 **Recv failure: Connection was reset** | 坑 6（GitHub TLS 被重置 → 只给 `github.com` 挂 `23292` 代理） |
| 桌面 Git Bash 图标是**空白纸** | 图标路径指向已不存在的 `Git\mingw64\…`（2.56 改名为 `ucrt64`）→ 见 [`git-bash-fix/README.md`](git-bash-fix/README.md) |
| Gemini 只剩落地页，提示 **isn't currently supported in your country** | 代理节点出口 IP 不被 Google 认（换节点即恢复）→ 见 [`gemini-zh/README.md`](gemini-zh/README.md) |
| Gemini 能打开，但发消息/生图失败，弹 **Something went wrong** | 机房 IP 被 Gemini 接口拒，必须换**家宽**节点 → 见 [`gemini-zh/README.md`](gemini-zh/README.md) 第三节 |
| Gemini 界面是英文，改不中文 | 跟随 Google **账号**首选语言，`--lang` 无效 → 见 [`gemini-zh/README.md`](gemini-zh/README.md) 第三节 |
| CC Switch 切换供应商后没生效 | 见 [`cc-switch-vscode/README.md`](cc-switch-vscode/README.md) 第四节 |
| 请求返回 400 / 401 | 见 [`cc-switch-vscode/README.md`](cc-switch-vscode/README.md) 第五节排错表 |
| 模型选择器里没有 WorkBuddy AI 分组 | 见 [`workbuddy-dsh/安装记录.md`](workbuddy-dsh/安装记录.md) 第九节 |

---

## 六、修改记录

| 日期 | 内容 |
|---|---|
| 2026-10-11 | CC Switch × VS Code 接入（修 `deepseek flash[1M]` 模型名导致 HTTP 400 的 Bug） |
| 2026-10-11 | DSH × WorkBuddy Connect `0.7.2` 插件安装（修 pnpm 构建脚本 + bundles 未写入两个坑） |
| 2026-10-12 | 安装 Git for Windows 2.56.0.2（x64）；VS Code 接入 Git Bash + Git |
| 2026-10-12 | 建立本仓库，配置 `.gitignore` 隔离密钥文件，首次推送 |
| 2026-10-14 | 修复桌面 + 开始菜单 Git Bash 快捷方式的图标路径（`mingw64` → `ucrt64`，Git 2.56 布局变更）；新增 `git-bash-fix/` |
| 2026-10-17 | 修复 Gemini 桌面版「不支持所在国家」（代理节点出口 IP 被 Google 拒，`02 美国` → `日本 A`）；新增 `gemini-zh/` |
| 2026-10-17 | 修复 Gemini「能打开但发消息/生图失败，弹 Something went wrong」：机房节点被接口拒，改用 `01 台湾 家宽`（HiNet 家宽）后文字与生图均正常 |
| 2026-10-19 | 修复 GitHub 直连被重置：仅对 `https://github.com` 配置 `http.proxy=127.0.0.1:23292`，VS Code 源代码管理恢复推送/拉取（坑 6） |
| 2026-10-19 | 把积压的 `git-bash-fix/`（15 个文件）与 `gemini-zh/`（11 个文件）拆成两次提交并推送，工作区 27 个文件 / +885 行全部入库 |
