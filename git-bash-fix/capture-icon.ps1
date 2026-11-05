param(
  [Parameter(Mandatory=$true)][string]$Out,
  [int]$X = 711, [int]$Y = 737, [int]$W = 96, [int]$H = 96,
  [int]$Pad = 40,
  [switch]$NoShowDesktop
)
Add-Type -AssemblyName System.Drawing, System.Windows.Forms
Add-Type -Namespace SD -Name Api -MemberDefinition @'
[DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
[DllImport("user32.dll")] public static extern void keybd_event(byte vk, byte scan, uint flags, IntPtr extra);
'@
[SD.Api]::SetProcessDPIAware() | Out-Null

function Show-Desktop {
  [SD.Api]::keybd_event(0x5B, 0, 0, [IntPtr]::Zero)   # LWIN down
  Start-Sleep -Milliseconds 60
  [SD.Api]::keybd_event(0x44, 0, 0, [IntPtr]::Zero)   # D down
  Start-Sleep -Milliseconds 60
  [SD.Api]::keybd_event(0x44, 0, 2, [IntPtr]::Zero)   # D up
  Start-Sleep -Milliseconds 60
  [SD.Api]::keybd_event(0x5B, 0, 2, [IntPtr]::Zero)   # LWIN up
}

if (-not $NoShowDesktop) { Show-Desktop; Start-Sleep -Milliseconds 900 }

$b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$full = New-Object System.Drawing.Bitmap($b.Width, $b.Height)
$g = [System.Drawing.Graphics]::FromImage($full)
$g.CopyFromScreen($b.X, $b.Y, 0, 0, (New-Object System.Drawing.Size($b.Width, $b.Height)))
$g.Dispose()

$cx = [Math]::Max(0, $X - $Pad); $cy = [Math]::Max(0, $Y - $Pad)
$cw = [int][Math]::Min($W + 2 * $Pad, $b.Width - $cx); $ch = [int][Math]::Min($H + 2 * $Pad, $b.Height - $cy)
$rect = New-Object System.Drawing.Rectangle -ArgumentList @($cx, $cy, $cw, $ch)
$crop = $full.Clone($rect, $full.PixelFormat)
$zw = $cw * 3; $zh = $ch * 3
$size = New-Object System.Drawing.Size -ArgumentList @($zw, $zh)
$zoom = New-Object System.Drawing.Bitmap -ArgumentList @($crop, $size)
$zoom.Save($Out, [System.Drawing.Imaging.ImageFormat]::Png)
$zoom.Dispose(); $crop.Dispose(); $full.Dispose()
Write-Output "saved $Out (crop ${cw}x${ch} at $cx,$cy, zoom x3)"

if (-not $NoShowDesktop) { Show-Desktop; Start-Sleep -Milliseconds 400; Write-Output "windows restored (Win+D toggled back)" }
