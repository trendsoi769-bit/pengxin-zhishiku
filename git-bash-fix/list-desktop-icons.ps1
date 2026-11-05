# Reads desktop icon names + screen positions via Win32 ListView messages.
# Output: "name<TAB>x<TAB>y<TAB>w<TAB>h"
Add-Type -Namespace LV -Name Api -MemberDefinition @'
[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr FindWindow(string cls, string win);
[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr FindWindowEx(IntPtr parent, IntPtr child, string cls, string win);
[DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr hWnd, uint msg, IntPtr wParam, IntPtr lParam);
[DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr hWnd, ref POINT p);
[DllImport("user32.dll")] public static extern IntPtr GetDesktopWindow();
[DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
[DllImport("kernel32.dll")] public static extern IntPtr OpenProcess(uint access, bool inherit, uint pid);
[DllImport("kernel32.dll")] public static extern IntPtr VirtualAllocEx(IntPtr hProc, IntPtr addr, IntPtr size, uint type, uint protect);
[DllImport("kernel32.dll")] public static extern bool VirtualFreeEx(IntPtr hProc, IntPtr addr, IntPtr size, uint type);
[DllImport("kernel32.dll")] public static extern bool WriteProcessMemory(IntPtr hProc, IntPtr addr, byte[] buf, IntPtr size, out IntPtr written);
[DllImport("kernel32.dll")] public static extern bool ReadProcessMemory(IntPtr hProc, IntPtr addr, byte[] buf, IntPtr size, out IntPtr read);
[DllImport("kernel32.dll")] public static extern bool CloseHandle(IntPtr h);
[DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out uint pid);
public struct POINT { public int X; public int Y; }
'@

[LV.Api]::SetProcessDPIAware() | Out-Null

function Get-DesktopListView {
  $progman = [LV.Api]::FindWindow("Progman", "Program Manager")
  $defview = [LV.Api]::FindWindowEx($progman, [IntPtr]::Zero, "SHELLDLL_DefView", $null)
  if ($defview -eq [IntPtr]::Zero) {
    # desktop icons may be hosted by a WorkerW window
    $worker = [IntPtr]::Zero
    do {
      $worker = [LV.Api]::FindWindowEx([IntPtr]::Zero, $worker, "WorkerW", $null)
      if ($worker -ne [IntPtr]::Zero) {
        $dv = [LV.Api]::FindWindowEx($worker, [IntPtr]::Zero, "SHELLDLL_DefView", $null)
        if ($dv -ne [IntPtr]::Zero) { $defview = $dv; break }
      }
    } while ($worker -ne [IntPtr]::Zero)
  }
  if ($defview -eq [IntPtr]::Zero) { return [IntPtr]::Zero }
  return [LV.Api]::FindWindowEx($defview, [IntPtr]::Zero, "SysListView32", $null)
}

$LVM_FIRST = 0x1000
$LVM_GETITEMCOUNT = $LVM_FIRST + 4
$LVM_GETITEMPOSITION = $LVM_FIRST + 16
$LVM_GETITEMTEXTW = $LVM_FIRST + 115
$LVIF_TEXT = 0x0001
$PROCESS_VM = 0x0008 -bor 0x0010 -bor 0x0020
$MEM_COMMIT_RESERVE = 0x1000 -bor 0x2000
$PAGE_READWRITE = 0x04
$MEM_RELEASE = 0x8000

$list = Get-DesktopListView
if ($list -eq [IntPtr]::Zero) {
  # fall back to UI Automation to locate the desktop icon container handle
  Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes
  $cls = New-Object System.Windows.Automation.PropertyCondition(
    [System.Windows.Automation.AutomationElement]::ClassNameProperty, "SysListView32")
  $el = [System.Windows.Automation.AutomationElement]::RootElement.FindFirst(
    [System.Windows.Automation.TreeScope]::Descendants, $cls)
  if ($el) { $list = [IntPtr]$el.Current.NativeWindowHandle }
}
if ($list -eq [IntPtr]::Zero) { Write-Output "ERR: desktop listview not found"; exit 1 }
Write-Output "listview hwnd: $list"

$pid_ = 0
[LV.Api]::GetWindowThreadProcessId($list, [ref]$pid_) | Out-Null
$hProc = [LV.Api]::OpenProcess($PROCESS_VM, $false, $pid_)
if ($hProc -eq [IntPtr]::Zero) { Write-Output "ERR: OpenProcess failed (pid $pid_)"; exit 1 }

$bufSize = 4096
$remote = [LV.Api]::VirtualAllocEx($hProc, [IntPtr]::Zero, [IntPtr]$bufSize, $MEM_COMMIT_RESERVE, $PAGE_READWRITE)
if ($remote -eq [IntPtr]::Zero) { Write-Output "ERR: VirtualAllocEx failed"; exit 1 }

$count = [int][LV.Api]::SendMessage($list, $LVM_GETITEMCOUNT, [IntPtr]::Zero, [IntPtr]::Zero)
Write-Output "items: $count"

for ($i = 0; $i -lt $count; $i++) {
  # --- name via LVM_GETITEMTEXTW ---
  $textRemote = [IntPtr]([int64]$remote + 1024)
  $struct = New-Object byte[] 96
  [BitConverter]::GetBytes([uint32]$LVIF_TEXT).CopyTo($struct, 0)
  [BitConverter]::GetBytes([int32]$i).CopyTo($struct, 4)
  [BitConverter]::GetBytes([int32]0).CopyTo($struct, 8)
  [BitConverter]::GetBytes([int64]$textRemote).CopyTo($struct, 24)
  [BitConverter]::GetBytes([int32]260).CopyTo($struct, 32)
  $w = [IntPtr]::Zero
  [LV.Api]::WriteProcessMemory($hProc, $remote, $struct, [IntPtr]96, [ref]$w) | Out-Null
  [LV.Api]::SendMessage($list, $LVM_GETITEMTEXTW, [IntPtr]$i, $remote) | Out-Null
  $txt = New-Object byte[] 520
  $r = [IntPtr]::Zero
  [LV.Api]::ReadProcessMemory($hProc, $textRemote, $txt, [IntPtr]520, [ref]$r) | Out-Null
  $name = [System.Text.Encoding]::Unicode.GetString($txt) -replace "`0.*$", ""

  # --- position via LVM_GETITEMPOSITION ---
  $posRemote = [IntPtr]([int64]$remote + 2048)
  [LV.Api]::SendMessage($list, $LVM_GETITEMPOSITION, [IntPtr]$i, $posRemote) | Out-Null
  $pb = New-Object byte[] 8
  [LV.Api]::ReadProcessMemory($hProc, $posRemote, $pb, [IntPtr]8, [ref]$r) | Out-Null
  $pt = New-Object LV.Api+POINT
  $pt.X = [BitConverter]::ToInt32($pb, 0)
  $pt.Y = [BitConverter]::ToInt32($pb, 4)
  [LV.Api]::ClientToScreen($list, [ref]$pt) | Out-Null

  Write-Output ("{0}`t{1}`t{2}`t{3}`t{4}" -f $name, $pt.X, $pt.Y, 96, 96)
}

[LV.Api]::VirtualFreeEx($hProc, $remote, [IntPtr]::Zero, $MEM_RELEASE) | Out-Null
[LV.Api]::CloseHandle($hProc) | Out-Null
