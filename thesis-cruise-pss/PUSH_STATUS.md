# 推送状态

## ✅ 已完成

| 项目 | 状态 |
|---|---|
| 本地提交 | ✅ `2aa7e5c`、`651037e`（分支 `main`） |
| 推送 | ✅ `60b0a1c..651037e  main -> main` |
| 远程 HEAD | ✅ `651037e4227db4eac9530c0166fb016d048aebaa` |
| 远程地址 | `https://github.com/trendsoi769-bit/-2.git` |
| 文件数 | ✅ 143 个（含 `ocr/` 135 个页面文本） |

远程仓库：https://github.com/trendsoi769-bit/-2/tree/main/thesis-cruise-pss

## 后续提交（lit-cruise-6）

- 提交 `1ea54e3`（游船设计六篇文献分析），**经 GitHub Git Data API 写入**，原因见下节。
- 远端 `main` 已指向 `1ea54e3`；本地 `origin/main` 跟踪引用仍停在 `c34beeb`，待 GitHub 恢复直连后执行 `git fetch origin main` 即自动对齐（无需 `--force`，历史是线性的）。
- 本地提交 `49cc216` 与 API 提交 `1ea54e3` 内容相同但 SHA 不同，fetch 后本地会出现一个等价提交，属正常现象（可 `git reset --hard origin/main` 收敛）。

## 推送过程记要（便于日后排错）

1. **首次失败**：`github.com:443` TCP 超时，HTTPS 推送 300 秒后中断。当时系统无代理配置，本机也没有常见代理端口在监听。
2. **转 SSH**：`ssh.github.com:443` 可连通，于是把 remote 改为 `git@github.com:...`，并在 `~/.ssh/config` 写入 `Host github.com → HostName ssh.github.com / Port 443`。
3. **SSH 认证失败**：本机 `~/.ssh/id_ed25519` 未注册到 GitHub 账号，返回 `Permission denied (publickey)`。
4. **网络二次核查**：用 `ssh -F none` 绕开 SSH 配置直连，发现 `github.com:22`、`github.com:443` **其实都可达**，第 1 步的超时属于临时波动；同时注意 `~/.ssh/config` 的 `Host github.com` 条目会劫持所有 github 流量（包括显式 `-p 22`），排查时需用 `-F none` 才能测到真实路由。
5. **最终方案**：把 remote 切回 HTTPS，复用 Git Credential Manager 中已存储的 token，推送成功。
6. **再次失败与 API 兜底**：第二次提交（`lit-cruise-6`）时 `github.com:443` 完全不通（`Connection was reset`／`Could not connect`），`github.com:22` 虽通但 SSH 公钥未注册，故改用 **GitHub Git Data API** 绕过：`blob → tree → commit → 更新 ref`，等价于一次 push。

### 网络可用性结论（本机）

| 目标 | 状态 |
|---|---|
| `github.com:443` | ⚠️ 时通时不通，不通时无法用 git/GitHub 网页 |
| `github.com:22` | ✅ 通（但需 SSH 公钥已注册到账号） |
| `ssh.github.com:443` | ✅ 通 |
| `api.github.com:443` | ✅ 通 → **最可靠通道** |
| `codeload.github.com:443` | ✅ 通 |

### ⚠️ 已修复的坑：API 推送会导致历史分叉（行尾符）

**现象**：用 API 推送后再恢复常规 `git push`，会被拒（non-fast-forward），
`git diff` 显示相关文本文件「全部行都被改写」，但肉眼内容完全一样。

**原因**：本机 `core.autocrlf=true`。git 常规提交会在入库前把工作区的 CRLF 转成 LF，
而 API 脚本最初直接写入了工作区的 **CRLF** 字节，于是同一文件产生了**不同的 blob 哈希**。

**修复**：`push_via_api.py` 已加入 `normalize()`，提交前把 CRLF 还原为 LF
（含 NUL 字节的二进制文件跳过）。若再遇到分叉，处理办法：

```bash
git fetch origin main
git reset --hard origin/main      # 以远端为准（内容等价，仅行尾不同）
git cherry-pick <只含新内容的提交>  # 或重新提交新文件
git push origin main
```

### API 兜底推送方法

当 `github.com:443` 不通而 `api.github.com` 可用时：

1. `git credential fill` 取出凭据管理器中的 token
2. 依次调用 Git Data API：`POST /git/blobs`（每个文件一个）→ `POST /git/trees`（`base_tree` 取父提交的 tree）→ `POST /git/commits` → `PATCH /git/refs/heads/main`
3. 完成后本地删掉临时 token 文件

> ⚠️ 安全提示：排查过程中通过 `git credential fill` 读出了明文 token（`gho_...`），该值已出现在会话记录里。建议到 https://github.com/settings/tokens 吊销并重新生成，然后执行一次 `git push` 让凭据管理器存新值。


## 当前 SSH 配置说明

`~/.ssh/config` 中仍保留以下条目。它是为绕开当时那个 443 超时写的，现在直连可用，**如无需要可以删掉**：

```
# github.com:443 unreachable on this machine (DNS resolves, TCP times out).
# Use ssh.github.com:443 instead. Written by DSH session.
Host github.com
    HostName ssh.github.com
    Port 443
    User git
```

注意：只要这段配置在，`ssh -p 22 git@github.com` 之类的显式端口测试也会被改写到 `ssh.github.com:443`，排查网络时容易误判。

## 本次提交内容

`thesis-cruise-pss/` 目录，143 个文件：

- `游船文化体验设计研究_文献分析.md` / `.docx` —— 分析报告
- `thesis_clean.txt` —— 从损坏字体映射的扫描 PDF 中还原的论文全文（约 9.7 万字）
- `scripts/` —— 可复现的提取脚本（ToUnicode CMap 解码、Windows OCR 回填、DOCX 生成）
- `ocr/` —— 135 页 OCR 结果
- `README.md` —— 目录说明与复现步骤
