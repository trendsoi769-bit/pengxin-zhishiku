param(
  [Parameter(Mandatory=$true)][int]$Hwnd,
  [int]$X = -1,
  [int]$Y = -1,
  [string]$Text = "",
  [switch]$Clear,
  [switch]$Send,
  [string]$Out = "",
  [int]$WaitSeconds = 6
)

Add-Type -AssemblyName System.Drawing, System.Windows.Forms
Add-Type -Namespace F -Name Api -MemberDefinition @'
[DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
[DllImport("user32.dll")] public static extern void mouse_event(uint flags, uint dx, uint dy, uint data, IntPtr extra);
[DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
[DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int n);
[DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
[DllImport("user32.dll")] public static extern bool BringWindowToTop(IntPtr h);
[DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
[DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, IntPtr pid);
[DllImport("kernel32.dll")] public static extern uint GetCurrentThreadId();
[DllImport("user32.dll")] public static extern bool AttachThreadInput(uint a, uint b, bool f);
[DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
public struct RECT { public int Left, Top, Right, Bottom; }
'@
[F.Api]::SetProcessDPIAware() | Out-Null
$h = [IntPtr]$Hwnd

function Activate([IntPtr]$win) {
  [F.Api]::ShowWindow($win, 9) | Out-Null
  [F.Api]::BringWindowToTop($win) | Out-Null
  $fg = [F.Api]::GetForegroundWindow()
  if ($fg -ne $win) {
    $tFg = [F.Api]::GetWindowThreadProcessId($fg, [IntPtr]::Zero)
    $tMe = [F.Api]::GetCurrentThreadId()
    [F.Api]::AttachThreadInput($tMe, $tFg, $true) | Out-Null
    [F.Api]::SetForegroundWindow($win) | Out-Null
    [F.Api]::AttachThreadInput($tMe, $tFg, $false) | Out-Null
  }
  Start-Sleep -Milliseconds 350
  return ([F.Api]::GetForegroundWindow() -eq $win)
}

$ok = Activate $h
if (-not $ok -and $PSBoundParameters.ContainsKey('X')) {
  # one activating click on the title area, then re-check
  $r = New-Object F.Api+RECT
  [F.Api]::GetWindowRect($h, [ref]$r) | Out-Null
  [F.Api]::SetCursorPos([int](($r.Left + $r.Right) / 2), [int]($r.Top + 8)) | Out-Null
  Start-Sleep -Milliseconds 150
  [F.Api]::mouse_event(0x0002, 0, 0, 0, [IntPtr]::Zero); Start-Sleep -Milliseconds 60; [F.Api]::mouse_event(0x0004, 0, 0, 0, [IntPtr]::Zero)
  Start-Sleep -Milliseconds 500
  $ok = ([F.Api]::GetForegroundWindow() -eq $h)
}
Write-Output "foreground-ok=$ok"
if (-not $ok) { Write-Output "ABORT: Gemini window is not foreground; refusing to send input"; exit 9 }

if ($X -ge 0 -and $Y -ge 0) {
  [F.Api]::SetCursorPos($X, $Y) | Out-Null
  Start-Sleep -Milliseconds 200
  [F.Api]::mouse_event(0x0002, 0, 0, 0, [IntPtr]::Zero); Start-Sleep -Milliseconds 70; [F.Api]::mouse_event(0x0004, 0, 0, 0, [IntPtr]::Zero)
  Start-Sleep -Milliseconds 400
  Write-Output "clicked ($X,$Y)"
}

if ($Text) {
  if ($Clear) {
    [System.Windows.Forms.SendKeys]::SendWait("^a")
    Start-Sleep -Milliseconds 150
    [System.Windows.Forms.SendKeys]::SendWait("{BACKSPACE}")
    Start-Sleep -Milliseconds 200
    Write-Output "cleared composer"
  }
  Set-Clipboard -Value $Text
  Start-Sleep -Milliseconds 200
  [System.Windows.Forms.SendKeys]::SendWait("^v")
  Start-Sleep -Milliseconds 900
  Write-Output "pasted ($($Text.Length) chars)"
}

if ($Send) {
  [System.Windows.Forms.SendKeys]::SendWait("{ENTER}")
  Write-Output "enter sent"
}

if ($Out) {
  Start-Sleep -Seconds $WaitSeconds
  $r = New-Object F.Api+RECT
  [F.Api]::GetWindowRect($h, [ref]$r) | Out-Null
  $scr = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
  $l = [Math]::Max($r.Left, $scr.X); $t = [Math]::Max($r.Top, $scr.Y)
  $rr = [Math]::Min($r.Right, $scr.X + $scr.Width); $b = [Math]::Min($r.Bottom, $scr.Y + $scr.Height)
  $w = $rr - $l; $ht = $b - $t
  $bmp = New-Object System.Drawing.Bitmap($w, $ht)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.CopyFromScreen($l, $t, 0, 0, (New-Object System.Drawing.Size($w, $ht)))
  $g.Dispose()
  $bmp.Save($Out, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
  Write-Output "saved $Out"
}
