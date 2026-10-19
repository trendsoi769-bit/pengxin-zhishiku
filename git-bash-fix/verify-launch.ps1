# Launches the desktop Git Bash shortcut, screenshots the mintty window, then closes it.
Add-Type -AssemblyName System.Drawing, System.Windows.Forms
Add-Type -Namespace MT -Name Api -MemberDefinition @'
[DllImport("user32.dll")] public static extern bool EnumWindows(EnumWindowsProc cb, IntPtr p);
public delegate bool EnumWindowsProc(IntPtr h, IntPtr p);
[DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowTextW(IntPtr h, System.Text.StringBuilder sb, int max);
[DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
[DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
[DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
[DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
public struct RECT { public int Left, Top, Right, Bottom; }
'@
[MT.Api]::SetProcessDPIAware() | Out-Null

$before = (Get-Process mintty -ErrorAction SilentlyContinue).Id
Write-Output "mintty before: $($before -join ',')"

# launch exactly what the desktop shortcut launches
Start-Process -FilePath "$env:USERPROFILE\Desktop\Git Bash.lnk"
Start-Sleep -Seconds 4

$procs = Get-Process mintty -ErrorAction SilentlyContinue
Write-Output "mintty after: $(($procs.Id) -join ',')"
$new = $procs | Where-Object { $before -notcontains $_.Id }
if (-not $new) { Write-Output "RESULT: FAIL - no new mintty window"; exit 1 }
Write-Output "RESULT: OK - mintty launched (pid $($new.Id -join ','))"

# find its visible window
$pids = $new.Id
$found = @()
$cb = [MT.Api+EnumWindowsProc]{
  param($h, $p)
  $wpid = 0; [MT.Api]::GetWindowThreadProcessId($h, [ref]$wpid) | Out-Null
  if ($pids -contains [int]$wpid -and [MT.Api]::IsWindowVisible($h)) {
    $sb = New-Object System.Text.StringBuilder 512
    [MT.Api]::GetWindowTextW($h, $sb, 512) | Out-Null
    $r = New-Object MT.Api+RECT
    [MT.Api]::GetWindowRect($h, [ref]$r) | Out-Null
    $script:found += [pscustomobject]@{ H=$h; Title=$sb.ToString(); L=$r.Left; T=$r.Top; W=($r.Right-$r.Left); HH=($r.Bottom-$r.Top) }
  }
  return $true
}
[MT.Api]::EnumWindows($cb, [IntPtr]::Zero) | Out-Null

$win = $found | Sort-Object W -Descending | Select-Object -First 1
if (-not $win) { Write-Output "RESULT: window not found"; exit 1 }
Write-Output ("window: '{0}' {1}x{2} at {3},{4}" -f $win.Title, $win.W, $win.HH, $win.L, $win.T)

[MT.Api]::SetForegroundWindow($win.H) | Out-Null
Start-Sleep -Milliseconds 700
$b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$l = [Math]::Max($win.L, 0); $t = [Math]::Max($win.T, 0)
$w = [Math]::Min($win.W, $b.Width - $l); $h2 = [Math]::Min($win.HH, $b.Height - $t)
$bmp = New-Object System.Drawing.Bitmap -ArgumentList @([int]$w, [int]$h2)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($l, $t, 0, 0, (New-Object System.Drawing.Size -ArgumentList @([int]$w, [int]$h2)))
$g.Dispose()
$out = Join-Path $PSScriptRoot 'git-bash-window.png'
$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
Write-Output "screenshot: $out"
