# 推送状态与待办

## 当前状态

| 项目 | 状态 |
|---|---|
| 本地提交 | ✅ 已完成，commit `2aa7e5c`（分支 `main`） |
| 远程地址 | `git@github.com:trendsoi769-bit/-2.git`（已由 HTTPS 改为 SSH） |
| SSH 通道配置 | ✅ 已写入 `~/.ssh/config`，经 `ssh.github.com:443` 绕开 443 封锁 |
| 推送 | ❌ **未完成**，需要你在 GitHub 授权本机公钥 |

## 为什么推不上去

本机网络环境限制，与代码和仓库无关：

- `github.com` DNS 可解析（`20.205.243.166`），但 **TCP 443 连接超时**，HTTPS 推送 300 秒后失败；
- 系统未配置代理（`http.proxy` / 环境变量 / Windows Internet 设置均为空），本机也没有常见本地代理端口（7890 / 7897 / 10809 / 1080 / 8080…）在监听；
- `ssh.github.com:443`、`api.github.com:443`、`codeload.github.com:443` 均可连通，因此改用 SSH over 443；
- 本机已有无密码 ed25519 密钥 `~/.ssh/id_ed25519`，但**该公钥尚未添加到 GitHub 账号**，所以认证返回 `Permission denied (publickey)`。

## 你需要做的一步（约 1 分钟）

1. 打开 https://github.com/settings/keys
2. 点 **New SSH key**，Title 随便填（例如 `windows-dsh`），Key type 选 **Authentication Key**
3. 把下面这一整行粘贴进 Key 输入框，保存：

```
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINo0k0OtSvteXZnoPRcq5predPlDmdVFUbnaR90HWeBC trendsoi769-bit@windows
```

4. 回到会话里说一声（例如"已添加"），我立刻验证并推送。

## 授权后我会执行的命令

```bash
# 1. 验证认证（期望出现 "Hi <用户名>! You've successfully authenticated"）
ssh -o StrictHostKeyChecking=accept-new -T git@github.com

# 2. 推送
git push origin main
```

## 如果不想用 SSH

在能直连 GitHub 的网络环境下，把远程切回 HTTPS 后直接推送即可（凭据助手为 `manager`，会弹窗登录）：

```bash
git remote set-url origin https://github.com/trendsoi769-bit/-2.git
git push origin main
```

## 本次提交内容

`thesis-cruise-pss/` 目录，142 个文件：

- `游船文化体验设计研究_文献分析.md` / `.docx` —— 分析报告
- `thesis_clean.txt` —— 从损坏字体映射的扫描 PDF 中还原的论文全文（约 9.7 万字）
- `scripts/` —— 可复现的提取脚本（ToUnicode CMap 解码、Windows OCR 回填）
- `ocr/` —— 135 页 OCR 结果
- `README.md` —— 目录说明与复现步骤
