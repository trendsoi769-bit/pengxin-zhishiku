# Repairs the stale Git Bash shortcut icon path (mingw64 -> ucrt64, Git for Windows 2.56 layout).
$ErrorActionPreference = 'Stop'

$backupDir = Join-Path $PSScriptRoot 'backup'
New-Item -ItemType Directory -Force -Path $backupDir | Out-Null

$goodIcon = "$env:LOCALAPPDATA\Programs\Git\ucrt64\share\git\git-for-windows.ico"
if (-not (Test-Path $goodIcon)) { throw "expected icon not found: $goodIcon" }
Write-Output "good icon: $goodIcon ($((Get-Item $goodIcon).Length) bytes)"

$targets = @(
  "$env:USERPROFILE\Desktop\Git Bash.lnk",
  "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Git Bash.lnk"
)

$shell = New-Object -ComObject WScript.Shell
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$results = @()

foreach ($t in $targets) {
  if (-not (Test-Path $t)) { Write-Output "SKIP (missing): $t"; continue }

  # --- backup ---
  $safe = ($t -replace '[\\/:*?"<>|]', '_')
  $bak = Join-Path $backupDir "$safe.$stamp.lnk"
  Copy-Item -LiteralPath $t -Destination $bak -Force
  Write-Output "backup -> $bak"

  # --- read, patch, write ---
  $before = $shell.CreateShortcut($t)
  $snapshot = [pscustomobject]@{
    Target = $before.TargetPath; Args = $before.Arguments
    WorkDir = $before.WorkingDirectory; Icon = $before.IconLocation
    Desc = $before.Description; Style = $before.WindowStyle
  }

  $lnk = $shell.CreateShortcut($t)
  $lnk.IconLocation = "$goodIcon,0"
  $lnk.Save()

  # --- verify (re-read from disk) ---
  $after = $shell.CreateShortcut($t)
  $ok = ($after.IconLocation -eq "$goodIcon,0") -and
        ($after.TargetPath -eq $snapshot.Target) -and
        ($after.Arguments -eq $snapshot.Args) -and
        ($after.WorkingDirectory -eq $snapshot.WorkDir)
  $results += [pscustomobject]@{
    Lnk = $t
    IconBefore = $snapshot.Icon
    IconAfter = $after.IconLocation
    IconFileExists = (Test-Path (($after.IconLocation -split ',')[0]))
    TargetUnchanged = ($after.TargetPath -eq $snapshot.Target)
    ArgsUnchanged = ($after.Arguments -eq $snapshot.Args)
    WorkDirUnchanged = ($after.WorkingDirectory -eq $snapshot.WorkDir)
    Pass = $ok
  }
}

Write-Output ''
Write-Output '=== repair result ==='
$results | Format-List | Out-String -Width 250

# --- ask the shell to refresh icons ---
Add-Type -Namespace SH -Name N -MemberDefinition @'
[DllImport("shell32.dll")] public static extern void SHChangeNotify(int eventId, uint flags, IntPtr item1, IntPtr item2);
'@
# SHCNE_ASSOCCHANGED = 0x08000000, SHCNF_IDLIST = 0
[SH.N]::SHChangeNotify(0x08000000, 0, [IntPtr]::Zero, [IntPtr]::Zero)
Write-Output 'SHChangeNotify(ASSOCCHANGED) sent'
