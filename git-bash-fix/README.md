# 桌面 Git Bash 图标修复（Git for Windows 2.56 的 ucrt64 路径变更）

**日期**：2026-10-14
**现象**：桌面（和开始菜单）的 **Git Bash** 图标显示为**空白纸图标**，双击仍能正常打开 Git Bash。

```
修复前：🖼️ 空白纸    修复后：🟧 彩色 Git 图标
```

---

## 一、根因

Git for Windows **2.56.0.2** 把运行时目录从 `mingw64` 换成了 **`ucrt64`**：

```
C:\Users\15450\AppData\Local\Programs\Git\
├── bin\  cmd\  dev\  etc\  tmp\  usr\
├── ucrt64\        ← 2.56 的新布局（旧版本叫 mingw64）
└── git-bash.exe  git-cmd.exe
```

但快捷方式里的图标路径**还是旧布局**：

```ini
; ❌ 文件不存在 → Windows 回退成"通用空白图标"
IconLocation = C:\Users\15450\AppData\Local\Programs\Git\mingw64\share\git\git-for-windows.ico,0

; ✅ 实际存在的文件
C:\Users\15450\AppData\Local\Programs\Git\ucrt64\share\git\git-for-windows.ico   (89,745 字节)
```

`Get-ChildItem -Recurse -Filter git-for-windows.ico` 在整个安装目录里**只能找到一个**，
就在 `ucrt64\share\git\` 下 —— 所以旧的 `mingw64` 路径必然解析失败。

> 注意：快捷方式的 **目标**（`git-bash.exe`）是好的，坏的只有**图标路径**。所以症状只是"图标丑"，
> 功能一直正常 —— 这也解释了为什么之前 `check-git-setup.ps1` 六项全过却仍看着不对。

## 二、受影响的两处快捷方式（全盘扫描 175 个 .lnk 的结果）

| # | 路径 | 修复前图标路径 | 文件存在 |
|---|---|---|---|
| 1 | `C:\Users\15450\Desktop\Git Bash.lnk` | `...\Git\mingw64\share\git\git-for-windows.ico,0` | ❌ |
| 2 | `C:\Users\15450\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Git Bash.lnk` | 同上 | ❌ |

两个快捷方式的目标/参数/起始位置都相同且正确：

```ini
Target  = C:\Users\15450\AppData\Local\Programs\Git\git-bash.exe
Args    = --cd-to-home
WorkDir = %HOMEDRIVE%%HOMEPATH%
```

## 三、修复内容

用 `WScript.Shell` 打开快捷方式 → 只改 `IconLocation` → `Save()`，**其它字段保持原样**：

| 快捷方式 | Icon（后） | 目标未变 | 参数未变 | 起始位置未变 |
|---|---|---|---|---|
| 桌面 Git Bash.lnk | `...\ucrt64\share\git\git-for-windows.ico,0` | ✅ | ✅ | ✅ |
| 开始菜单 Git Bash.lnk | 同上 | ✅ | ✅ | ✅ |

改完后发 `SHChangeNotify(SHCNE_ASSOCCHANGED)` + `ie4uinit.exe -show` 刷新图标缓存。

## 四、验证（三层）

1. **文件层**：改后重新读取 `.lnk`，`IconLocation` 指向的文件 `Test-Path` = True。
2. **像素层**：Win+D 显示桌面 → 截取图标所在区域（桌面图标坐标由 `list-desktop-icons.ps1` 用
   `LVM_GETITEMPOSITION` 读出：Git Bash 在 `x=711, y=737`）→ 对比：
   - `icon-before.png`：空白纸图标
   - `icon-after.png`：彩色 Git 图标 ✅
3. **功能层**：直接通过桌面快捷方式启动 → mintty 窗口出现，标题 `UCRT64:/c/Users/15450`，
   提示符 `15450@ UCRT64 ~ $`（见 `git-bash-window.png`）。验证后已关闭该窗口。

> 顺带确认：标题里的 **UCRT64** 正是新布局的体现（旧版显示 MINGW64），与目录改名互相印证。

## 五、目录内的脚本

| 脚本 | 作用 |
|---|---|
| `scan-shortcuts.ps1` | 扫描桌面/开始菜单/任务栏的 175 个 `.lnk`，挑出图标路径失效或指向 `mingw64` 的项 |
| `fix-shortcut-icons.ps1` | **修复脚本**：备份 → 改 `IconLocation` → 重新读盘校验 → 刷新图标缓存 |
| `list-desktop-icons.ps1` | 用 Win32 ListView 消息（`LVM_GETITEMTEXT`/`LVM_GETITEMPOSITION`）列出桌面图标名字与屏幕坐标 |
| `capture-icon.ps1` | Win+D 显示桌面 → 截取指定图标区域并放大 3 倍 → 再 Win+D 还原窗口 |
| `verify-launch.ps1` | 通过桌面快捷方式启动，确认 mintty 窗口真的出现，并截图 |

运行方式（本机执行策略为 `Restricted`，`.ps1` 必须带 `-ExecutionPolicy Bypass`）：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scan-shortcuts.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\fix-shortcut-icons.ps1
```

## 六、回滚

备份在 `backup\`（文件名里带时间戳），复制回原位即可：

```powershell
Copy-Item '.\backup\C__Users_15450_Desktop_Git Bash.lnk.20261014-084200.lnk' `
          "$env:USERPROFILE\Desktop\Git Bash.lnk" -Force
Copy-Item '.\backup\C__Users_15450_AppData_Roaming_Microsoft_Windows_Start Menu_Programs_Git Bash.lnk.20261014-084200.lnk' `
          "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Git Bash.lnk" -Force
ie4uinit.exe -show
```

## 七、以后怎么防

- **Git 升级/重装后**再跑一次 `scan-shortcuts.ps1`：目录布局（`mingw64` ↔ `ucrt64`）随版本变，
  而安装器写入的图标路径未必跟着变。
- 判断图标坏没坏，**不要只看 `Test-Path` 目标 exe**：图标路径是独立字段，要单独校验。
- 如果哪天想在 Git Bash 里显示中文提示（`LANG=zh_CN.UTF-8`）或改默认起始目录，
  改的是 `~/.bashrc` / 快捷方式的 `WorkDir`，与本次修复无关。
