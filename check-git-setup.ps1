<#
.SYNOPSIS
    本机 Git / Git Bash / VS Code Git 集成的健康自检。

.DESCRIPTION
    依次检查：
      1. Git 可执行文件是否在位、版本是否正常
      2. VS Code 的 git.path 是否有效（重点：必须绝对路径，不能是 ${env:...}）
      3. Git 身份（user.name / user.email）是否配好
      4. 本仓库与远端的连通性、同步状态
      5. .gitignore 是否仍在保护密钥文件（防误提交）
      6. Git Bash 环境是否正常（TERM / LANG / 中文输出）

    退出码：0 = 全部通过，1 = 存在失败项。

.PARAMETER NoNetwork
    跳过所有联网检查（远端连通性、ls-remote），只做本地检查。

.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File .\check-git-setup.ps1

.NOTES
    本文件必须保持 UTF-8 with BOM —— Windows PowerShell 5.1 对无 BOM 的 .ps1
    会按 ANSI(GBK) 解码，中文会把字符串引号撑破而报语法错误。
#>
#Requires -Version 5.1
[CmdletBinding()]
param(
    [switch]$NoNetwork
)

$ErrorActionPreference = 'Continue'
$script:Fail = 0
$script:Warn = 0

function Write-Head($t) { Write-Host ''; Write-Host "== $t ==" -ForegroundColor Cyan }
function Write-Pass($t) { Write-Host "  [OK]   $t" -ForegroundColor Green }
function Write-Warn2($t) { Write-Host "  [注意] $t" -ForegroundColor Yellow; $script:Warn++ }
function Write-Fail2($t) { Write-Host "  [失败] $t" -ForegroundColor Red; $script:Fail++ }
function Write-Info($t) { Write-Host "         $t" -ForegroundColor DarkGray }

$repo = $PSScriptRoot
$vscodeSettings = Join-Path $env:APPDATA 'Code\User\settings.json'
$gitCmd = Join-Path $env:LOCALAPPDATA 'Programs\Git\cmd\git.exe'

Write-Host 'Git / Git Bash / VS Code 集成健康自检' -ForegroundColor White
Write-Info ("时间: " + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
Write-Info "仓库: $repo"

# ---------- 1. Git 本体 ----------
Write-Head '1. Git 可执行文件'

if (-not (Test-Path $gitCmd)) {
    Write-Fail2 "找不到 $gitCmd"
    Write-Info '修复：重新安装 Git for Windows（认准 x64，不要 arm64）'
} else {
    $ver = (& $gitCmd --version 2>&1) -join ''
    Write-Pass "git 存在: $ver"

    # 架构检查：确认是 x64 而非 arm64
    $b = [IO.File]::ReadAllBytes($gitCmd)
    $pe = [BitConverter]::ToInt32($b, 0x3C)
    $machine = [BitConverter]::ToUInt16($b, $pe + 4)
    if ($machine -eq 0x8664) { Write-Pass '架构 = x64 / AMD64' }
    else { Write-Warn2 ("架构 = 0x{0:X4}（0x8664 才是 x64，0xAA64 是 ARM64）" -f $machine) }

    $bash = Join-Path $env:LOCALAPPDATA 'Programs\Git\bin\bash.exe'
    if (Test-Path $bash) { Write-Pass 'Git Bash (bin\bash.exe) 在位' }
    else { Write-Fail2 '找不到 bin\bash.exe' }

    $lnk = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Git Bash.lnk'
    if (Test-Path $lnk) { Write-Pass '桌面有 Git Bash 快捷方式' }
    else { Write-Warn2 '桌面没有 Git Bash 快捷方式（不影响使用，可用 Win+R 输入 git-bash）' }
}

# ---------- 2. VS Code git.path ----------
Write-Head '2. VS Code git.path 配置'

if (-not (Test-Path $vscodeSettings)) {
    Write-Warn2 "找不到 $vscodeSettings"
} else {
    $raw = Get-Content $vscodeSettings -Raw -Encoding UTF8
    $m = [regex]::Match($raw, '"git\.path"\s*:\s*"([^"]*)"')
    if (-not $m.Success) {
        Write-Warn2 '未设置 git.path —— VS Code 会自己从 PATH 找 git'
        Write-Info '若源代码管理面板提示「下载 Git」，就必须显式设成绝对路径'
    } else {
        $p = $m.Groups[1].Value -replace '\\\\', '\'
        if ($p -match '\$\{env:') {
            Write-Fail2 "git.path 含 `$`{env:...} 变量：$p"
            Write-Info 'VS Code 的 Git 扩展不会展开变量，会 spawn 失败报 ENOENT'
            Write-Info '修复：改成绝对路径，例如 C:\Users\<你>\AppData\Local\Programs\Git\cmd\git.exe'
        } elseif (Test-Path $p) {
            Write-Pass "git.path 是绝对路径且文件存在: $p"
        } else {
            Write-Fail2 "git.path 指向的文件不存在: $p"
        }
    }
    if ($raw -match '"git\.enabled"\s*:\s*true') { Write-Pass 'git.enabled = true' }
    else { Write-Warn2 'git.enabled 未显式设为 true' }

    if ($raw -match '"terminal\.integrated\.defaultProfile\.windows"\s*:\s*"([^"]*)"') {
        Write-Pass ("默认终端 = " + $matches[1])
    }
}

# ---------- 3. Git 身份 ----------
Write-Head '3. 提交身份'

$un = (& $gitCmd config --global --get user.name 2>&1) -join ''
$ue = (& $gitCmd config --global --get user.email 2>&1) -join ''
if ([string]::IsNullOrWhiteSpace($un)) { Write-Fail2 'user.name 未配置 —— 无法提交' }
else { Write-Pass "user.name  = $un" }
if ([string]::IsNullOrWhiteSpace($ue)) { Write-Fail2 'user.email 未配置 —— 无法提交' }
else { Write-Pass "user.email = $ue" }

if ($un -match '^[A-Za-z0-9._-]+$') {
    Write-Info '提示：user.name 会永久写进每条提交并公开可见，想用真名可执行：'
    Write-Info '      git config --global user.name "你的名字"'
}

# ---------- 4. 仓库与远端 ----------
Write-Head '4. 仓库与远端同步'

if (-not (Test-Path (Join-Path $repo '.git'))) {
    Write-Warn2 "$repo 不是 Git 仓库"
} else {
    Push-Location $repo
    try {
        $branch = (& $gitCmd rev-parse --abbrev-ref HEAD 2>&1) -join ''
        Write-Pass "当前分支: $branch"

        $remote = (& $gitCmd remote get-url origin 2>&1) -join ''
        if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($remote)) {
            Write-Warn2 '未配置远端 origin'
        } else {
            Write-Pass "远端: $remote"

            $dirty = @(& $gitCmd status --porcelain 2>&1)
            if ($dirty.Count -gt 0) { Write-Warn2 ("工作区有 $($dirty.Count) 处未提交改动") }
            else { Write-Pass '工作区干净，无未提交改动' }

            if ($NoNetwork) {
                Write-Info '已按 -NoNetwork 跳过远端连通性检查'
            } else {
                $env:GIT_TERMINAL_PROMPT = '0'
                $ls = (& $gitCmd ls-remote origin "refs/heads/$branch" 2>&1) -join ' '
                if ($LASTEXITCODE -ne 0) {
                    Write-Warn2 '连不上远端（凭据失效或网络问题）'
                    Write-Info '修复：在 Git Bash 里执行一次 git push，按提示重新授权'
                } else {
                    $remoteHash = ($ls -split '\s+')[0]
                    $localHash = (& $gitCmd rev-parse HEAD 2>&1) -join ''
                    Write-Pass '远端可访问，凭据有效'
                    if ($remoteHash -eq $localHash) {
                        Write-Pass "本地与远端一致 ($($localHash.Substring(0,7)))"
                    } else {
                        Write-Warn2 '本地与远端不一致 —— 需要 push 或 pull'
                        Write-Info ("本地 " + $localHash.Substring(0,7) + " / 远端 " + $remoteHash.Substring(0,7))
                    }
                }
            }
        }
    } finally { Pop-Location }
}

# ---------- 5. 密钥防护 ----------
Write-Head '5. 密钥防护 (.gitignore)'

Push-Location $repo
try {
    $mustIgnore = @(
        'cc-switch-vscode/backup-20261011-221654/claude-settings.json',
        'cc-switch-vscode/backup-20261011-221654/cc-switch.db'
    )
    foreach ($f in $mustIgnore) {
        if (Test-Path (Join-Path $repo $f)) {
            & $gitCmd check-ignore -q $f 2>$null
            if ($LASTEXITCODE -eq 0) { Write-Pass "已忽略敏感文件: $f" }
            else { Write-Fail2 "敏感文件未被忽略！$f" ; Write-Info '立即检查 .gitignore，切勿提交' }
        }
    }

    # 已提交内容中是否混入密钥
    $tracked = @(& $gitCmd ls-files 2>&1)
    $suspect = @($tracked | Where-Object { $_ -match '(?i)settings\.json$|\.db$|\.env|\.key$|\.pem$|credential' })
    if ($suspect.Count -gt 0) {
        Write-Warn2 '以下已跟踪文件名字可疑，请人工确认不含密钥：'
        $suspect | ForEach-Object { Write-Info $_ }
    } else { Write-Pass '已跟踪文件中没有可疑的密钥类文件名' }

    # 历史里是否含真实密钥值
    $found = @(& $gitCmd grep -I -E 'sk-[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9]{25,}' HEAD 2>$null)
    if ($found.Count -gt 0) {
        Write-Fail2 '提交历史中发现疑似真实密钥！'
        $found | Select-Object -First 3 | ForEach-Object { Write-Info $_ }
    } else { Write-Pass '提交历史中未发现真实密钥值' }
} finally { Pop-Location }

# ---------- 6. Git Bash 环境 ----------
Write-Head '6. Git Bash 运行环境'

$bash = Join-Path $env:LOCALAPPDATA 'Programs\Git\bin\bash.exe'
if (Test-Path $bash) {
    $env:TERM = 'xterm-256color'
    $env:LANG = 'en_US.UTF-8'
    # 用临时脚本文件探测，而不是 bash -c "..."。
    # 原因：--login 会加载 /etc/profile，它会重置 $TERM 等变量；配合 PowerShell
    # 对 -c 参数的引号处理，极易出现 "xterm-256color: command not found" 这类假错误。
    # 走文件则完全没有引号/转义问题。
    $probe = Join-Path ([IO.Path]::GetTempPath()) ("gitprobe-" + [Guid]::NewGuid().ToString('N') + ".sh")
    $sh = "printf '%s|%s|%s|%s`n' `"`$BASH_VERSION`" `"`${TERM:-none}`" `"`${LANG:-none}`" `"`$(command -v git || echo MISSING)`""
    try {
        # 必须是 LF 换行，否则 bash 会报 $'\r': command not found
        [IO.File]::WriteAllText($probe, $sh + "`n", (New-Object Text.UTF8Encoding($false)))
        $out = (& $bash --login $probe 2>&1) -join ''
        $parts = @($out.Trim() -split '\|')
        if ($parts.Count -ge 4 -and $parts[0] -match '^\d+\.') {
            Write-Pass "bash 版本 = $($parts[0])"
            Write-Pass "TERM = $($parts[1])   LANG = $($parts[2])"
            if ($parts[3] -eq 'MISSING') { Write-Warn2 '在 Git Bash 登录环境里找不到 git 命令' }
            else { Write-Pass "git 在登录环境可见: $($parts[3])" }
        } else {
            Write-Warn2 "bash 环境读取异常: $($out.Trim())"
        }
    } finally {
        if (Test-Path $probe) { Remove-Item $probe -Force -ErrorAction SilentlyContinue }
    }
} else {
    Write-Fail2 '找不到 bin\bash.exe，无法检查 Git Bash 环境'
}

# ---------- 汇总 ----------
Write-Head '结论'
if ($script:Fail -gt 0) {
    Write-Host "  有 $($script:Fail) 项失败、$($script:Warn) 项需注意。" -ForegroundColor Red
    exit 1
} elseif ($script:Warn -gt 0) {
    Write-Host "  全部关键项通过，$($script:Warn) 项需注意。" -ForegroundColor Yellow
    exit 0
} else {
    Write-Host '  全部通过 —— Git、Git Bash、VS Code 集成均正常。' -ForegroundColor Green
    exit 0
}
