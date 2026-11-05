param(
  [string]$Out = "C:\Users\15450\Documents\deepseek-harness\default-workspace\gemini-zh\now.png",
  [int]$WaitSeconds = 14,
  [string]$LaunchArgs = "",
  [switch]$NoLaunch
)

Add-Type -AssemblyName System.Drawing, System.Windows.Forms
Add-Type -Namespace GW -Name Api -MemberDefinition @'
[DllImport("user32.dll")] public static extern bool EnumWindows(EnumWindowsProc cb, IntPtr p);
public delegate bool EnumWindowsProc(IntPtr h, IntPtr p);
[DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowTextW(IntPtr h, System.Text.StringBuilder sb, int max);
[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetClassNameW(IntPtr h, System.Text.StringBuilder sb, int max);
[DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
[DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
[DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
[DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int n);
[DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
[DllImport("user32.dll")] public static extern bool BringWindowToTop(IntPtr h);
public struct RECT { public int Left, Top, Right, Bottom; }
'@
[GW.Api]::SetProcessDPIAware() | Out-Null

function Get-GeminiWindows {
  $res = New-Object System.Collections.ArrayList
  $cb = [GW.Api+EnumWindowsProc]{
    param($h, $l)
    $procId = 0
    [GW.Api]::GetWindowThreadProcessId($h, [ref]$procId) | Out-Null
    $p = Get-Process -Id $procId -ErrorAction SilentlyContinue
    if ($p -and $p.ProcessName -match '^Gemini') {
      $sb = New-Object System.Text.StringBuilder 512
      [GW.Api]::GetWindowTextW($h, $sb, 512) | Out-Null
      $cls = New-Object System.Text.StringBuilder 256
      [GW.Api]::GetClassNameW($h, $cls, 256) | Out-Null
      [void]$res.Add([pscustomobject]@{ H = $h; Pid = $procId; Title = $sb.ToString(); Class = $cls.ToString(); Visible = [GW.Api]::IsWindowVisible($h) })
    }
    return $true
  }
  [GW.Api]::EnumWindows($cb, [IntPtr]::Zero) | Out-Null
  return $res
}

if (-not $NoLaunch) {
  Remove-Item Env:\ELECTRON_RUN_AS_NODE -ErrorAction SilentlyContinue
  if ($LaunchArgs) {
    Start-Process 'C:\Users\15450\AppData\Local\Google\Gemini\Gemini.exe' -ArgumentList $LaunchArgs
  } else {
    Start-Process 'C:\Users\15450\AppData\Local\Google\Gemini\Gemini.exe'
  }
  Start-Sleep -Seconds $WaitSeconds
}

$wins = Get-GeminiWindows
$wins | Format-Table -AutoSize | Out-String -Width 200 | Write-Output

$main = $wins | Where-Object { $_.Visible -and $_.Title -eq 'Gemini' } | Select-Object -First 1
if (-not $main) { $main = $wins | Where-Object { $_.Visible } | Sort-Object { $_.Title.Length } -Descending | Select-Object -First 1 }
if (-not $main) { Write-Output 'NO VISIBLE GEMINI WINDOW'; exit 2 }

$h = [IntPtr]$main.H
[GW.Api]::ShowWindow($h, 9) | Out-Null
[GW.Api]::BringWindowToTop($h) | Out-Null
[GW.Api]::SetForegroundWindow($h) | Out-Null
Start-Sleep -Milliseconds 1500

$r = New-Object GW.Api+RECT
[GW.Api]::GetWindowRect($h, [ref]$r) | Out-Null
$screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$l = [Math]::Max($r.Left, $screen.X); $t = [Math]::Max($r.Top, $screen.Y)
$rr = [Math]::Min($r.Right, $screen.X + $screen.Width); $b = [Math]::Min($r.Bottom, $screen.Y + $screen.Height)
$w = $rr - $l; $ht = $b - $t
Write-Output "hwnd=$($main.H) title='$($main.Title)' rect=($($r.Left),$($r.Top))-($($r.Right),$($r.Bottom)) capture=${w}x${ht}"
if ($w -le 0 -or $ht -le 0) { Write-Output 'nothing to capture'; exit 3 }
$bmp = New-Object System.Drawing.Bitmap($w, $ht)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($l, $t, 0, 0, (New-Object System.Drawing.Size($w, $ht)))
$g.Dispose()
$bmp.Save($Out, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
Write-Output "saved: $Out"
