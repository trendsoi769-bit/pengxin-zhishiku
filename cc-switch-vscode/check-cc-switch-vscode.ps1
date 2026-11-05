<#
.SYNOPSIS
    CC Switch × VS Code (Claude Code 扩展) 接入体检。

.DESCRIPTION
    依次检查：
      1. ~\.claude\settings.json 是否由 CC Switch 正确写入（BASE_URL / TOKEN / MODEL）
      2. VS Code 用户设置里的 claudeCode.disableLoginPrompt
      3. 用当前配置真实打一次 API 请求，确认「配置能用」而不是「配置看起来对」
      4. 是否有改动前启动的旧 claude 进程仍占着旧配置

    退出码：0 = 全部通过，1 = 存在失败项。

.PARAMETER SkipApiProbe
    跳过第 3 步的联网探测（不消耗任何 token）。

.EXAMPLE
    pwsh -File .\check-cc-switch-vscode.ps1
#>
#Requires -Version 5.1
[CmdletBinding()]
param(
    [switch]$SkipApiProbe
)

$ErrorActionPreference = 'Continue'
$script:Fail = 0
$script:Warn = 0

function Write-Head($text) {
    Write-Host ''
    Write-Host "== $text ==" -ForegroundColor Cyan
}
function Write-Pass($text) { Write-Host "  [OK]   $text" -ForegroundColor Green }
function Write-Warn2($text) { Write-Host "  [注意] $text" -ForegroundColor Yellow; $script:Warn++ }
function Write-Fail2($text) { Write-Host "  [失败] $text" -ForegroundColor Red; $script:Fail++ }
function Write-Info($text) { Write-Host "         $text" -ForegroundColor DarkGray }

$claudeSettings = Join-Path $env:USERPROFILE '.claude\settings.json'
$vscodeSettings = Join-Path $env:APPDATA 'Code\User\settings.json'

Write-Host 'CC Switch x VS Code 接入体检' -ForegroundColor White
Write-Info ("时间: " + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))

# ---------- 1. Claude 侧配置 ----------
Write-Head '1. Claude 配置 (~\.claude\settings.json)'

$env_block = $null
if (-not (Test-Path $claudeSettings)) {
    Write-Fail2 "找不到 $claudeSettings"
} else {
    try {
        $cfg = Get-Content $claudeSettings -Raw -Encoding UTF8 | ConvertFrom-Json
        $env_block = $cfg.env
    } catch {
        Write-Fail2 "JSON 解析失败: $($_.Exception.Message)"
    }

    if ($env_block) {
        foreach ($need in @('ANTHROPIC_BASE_URL', 'ANTHROPIC_AUTH_TOKEN', 'ANTHROPIC_MODEL')) {
            $v = $env_block.$need
            if ([string]::IsNullOrWhiteSpace($v)) {
                Write-Fail2 "$need 缺失或为空 —— CC Switch 里该供应商没配全"
            } elseif ($need -eq 'ANTHROPIC_AUTH_TOKEN') {
                Write-Pass ("$need = " + $v.Substring(0, [Math]::Min(10, $v.Length)) + '...(' + $v.Length + ' 字符)')
            } else {
                Write-Pass "$need = $v"
            }
        }
        Write-Info ("Sonnet/Opus 档位 -> " + $env_block.ANTHROPIC_DEFAULT_SONNET_MODEL + ' / ' + $env_block.ANTHROPIC_DEFAULT_OPUS_MODEL)
        Write-Info ("Haiku 档位        -> " + $env_block.ANTHROPIC_DEFAULT_HAIKU_MODEL)
    }
}

# ---------- 2. VS Code 侧设置 ----------
Write-Head '2. VS Code 用户设置 (claudeCode.*)'

if (-not (Test-Path $vscodeSettings)) {
    Write-Warn2 "找不到 $vscodeSettings（VS Code 从未改过用户设置？）"
} else {
    # 该文件含 // 注释，PowerShell 5.1 的 ConvertFrom-Json 无法解析，改用文本匹配
    $raw = Get-Content $vscodeSettings -Raw -Encoding UTF8
    if ($raw -match '"claudeCode\.disableLoginPrompt"\s*:\s*true') {
        Write-Pass 'claudeCode.disableLoginPrompt = true（第三方供应商下不会再弹官方登录）'
    } else {
        Write-Warn2 'claudeCode.disableLoginPrompt 未设为 true —— 扩展可能要求登录 Anthropic 账号'
        Write-Info '修复：在 VS Code 设置里加 "claudeCode.disableLoginPrompt": true'
    }
    if ($raw -match '"claudeCode\.environmentVariables"\s*:\s*\[') {
        Write-Warn2 '检测到 claudeCode.environmentVariables —— 它会覆盖 ~\.claude\settings.json'
        Write-Info '两边同时写容易在 CC Switch 切换供应商后互相打架，建议只保留 settings.json 一份'
    } else {
        Write-Pass '未重复写 claudeCode.environmentVariables（配置只有一份真源）'
    }
}

# ---------- 3. 真实 API 探测 ----------
Write-Head '3. 真实请求探测'

if ($SkipApiProbe) {
    Write-Info '已按 -SkipApiProbe 跳过'
} elseif (-not $env_block -or [string]::IsNullOrWhiteSpace($env_block.ANTHROPIC_BASE_URL) -or
          [string]::IsNullOrWhiteSpace($env_block.ANTHROPIC_MODEL) -or
          [string]::IsNullOrWhiteSpace($env_block.ANTHROPIC_AUTH_TOKEN)) {
    Write-Warn2 '配置不全，无法探测'
} else {
    $uri = $env_block.ANTHROPIC_BASE_URL.TrimEnd('/') + '/v1/messages'
    $model = $env_block.ANTHROPIC_MODEL
    $tok = $env_block.ANTHROPIC_AUTH_TOKEN
    $body = @{ model = $model; max_tokens = 1; messages = @(@{ role = 'user'; content = 'ping' }) } |
        ConvertTo-Json -Depth 5 -Compress

    Write-Info "POST $uri"
    Write-Info "model = $model （max_tokens=1，几乎不产生费用）"
    try {
        $r = Invoke-WebRequest -Uri $uri -Method POST -UseBasicParsing -TimeoutSec 45 `
            -Headers @{ Authorization = "Bearer $tok"; 'anthropic-version' = '2023-06-01' } `
            -ContentType 'application/json' -Body $body
        Write-Pass "HTTP $($r.StatusCode) —— 当前配置可用，VS Code 里的新会话会走这条链路"
    } catch {
        $resp = $_.Exception.Response
        $status = if ($resp) { [int]$resp.StatusCode } else { 0 }
        $detail = ''
        if ($resp) {
            try { $sr = New-Object System.IO.StreamReader($resp.GetResponseStream()); $detail = $sr.ReadToEnd() } catch { }
        }
        if ($detail.Length -gt 300) { $detail = $detail.Substring(0, 300) }
        switch ($status) {
            400 {
                Write-Fail2 "HTTP 400 —— 模型名 '$model' 不被端点接受"
                Write-Info '去 CC Switch 里改该供应商的 ANTHROPIC_MODEL（本机 DeepSeek 只认 deepseek-flash / deepseek-v4-pro）'
            }
            401 { Write-Fail2 'HTTP 401 —— API Key 无效或过期，去 CC Switch 更新该供应商的 ANTHROPIC_AUTH_TOKEN' }
            403 { Write-Fail2 'HTTP 403 —— 无权限，检查该 Key 的可用范围' }
            404 { Write-Fail2 'HTTP 404 —— BASE_URL 不对，检查 ANTHROPIC_BASE_URL 是否多了/少了路径段' }
            0 { Write-Fail2 "连不上端点：$($_.Exception.Message)" }
            default { Write-Fail2 "HTTP $status —— $detail" }
        }
        if ($detail) { Write-Info ("响应: " + $detail) }
    }
}

# ---------- 4. 旧进程 ----------
Write-Head '4. 残留旧会话进程'

$procs = @(Get-Process claude -ErrorAction SilentlyContinue)
if ($procs.Count -eq 0) {
    Write-Pass '没有正在运行的 claude 进程'
} else {
    $old = @($procs | Where-Object { $_.StartTime -lt (Get-Item $claudeSettings).LastWriteTime })
    if ($old.Count -gt 0) {
        Write-Warn2 "$($old.Count) 个 claude 进程是在当前配置写入之前启动的，仍持有旧配置"
        Write-Info '在 VS Code 里关掉这些 Claude 会话（或 Reload Window）后重开，才会用上新供应商/模型'
    } else {
        Write-Pass "$($procs.Count) 个 claude 进程均为当前配置之后启动"
    }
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
    Write-Host '  全部通过 —— CC Switch 的供应商配置在 VS Code 的 Claude Code 里可用。' -ForegroundColor Green
    exit 0
}
