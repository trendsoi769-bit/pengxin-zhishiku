param(
  [Parameter(Mandatory=$true)][int]$Hwnd,
  [Parameter(Mandatory=$true)][string]$Out
)
Add-Type -AssemblyName System.Drawing, System.Windows.Forms
Add-Type -Namespace G3 -Name Cap3 -MemberDefinition @'
[DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr hWnd, out RECT lpRect);
[DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
[DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
[DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
[DllImport("user32.dll")] public static extern bool BringWindowToTop(IntPtr hWnd);
public struct RECT { public int Left, Top, Right, Bottom; }
'@
[G3.Cap3]::SetProcessDPIAware() | Out-Null
$h = [IntPtr]$Hwnd
[G3.Cap3]::ShowWindow($h, 9) | Out-Null      # SW_RESTORE
[G3.Cap3]::BringWindowToTop($h) | Out-Null
[G3.Cap3]::SetForegroundWindow($h) | Out-Null
Start-Sleep -Milliseconds 1200

$r = New-Object G3.Cap3+RECT
[G3.Cap3]::GetWindowRect($h, [ref]$r) | Out-Null
$screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
Write-Output "window rect: ($($r.Left),$($r.Top))-($($r.Right),$($r.Bottom)); screen: $($screen.Width)x$($screen.Height) at ($($screen.X),$($screen.Y))"

# clamp to on-screen area
$l = [Math]::Max($r.Left, $screen.X)
$t = [Math]::Max($r.Top, $screen.Y)
$rr = [Math]::Min($r.Right, $screen.X + $screen.Width)
$b = [Math]::Min($r.Bottom, $screen.Y + $screen.Height)
$w = $rr - $l; $ht = $b - $t
Write-Output "capture region: ${w}x${ht} at ($l,$t)"
if ($w -le 0 -or $ht -le 0) { Write-Output "nothing on screen to capture"; exit 1 }

$bmp = New-Object System.Drawing.Bitmap($w, $ht)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($l, $t, 0, 0, (New-Object System.Drawing.Size($w, $ht)))
$g.Dispose()
$bmp.Save($Out, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
Write-Output "saved screen capture: $Out"
