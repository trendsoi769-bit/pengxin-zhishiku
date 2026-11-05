# Scans user-visible .lnk files for stale Git icon paths (mingw64) after the 2.56 upgrade to ucrt64.
$shell = New-Object -ComObject WScript.Shell
$roots = @(
  "$env:USERPROFILE\Desktop",
  "$env:PUBLIC\Desktop",
  "$env:APPDATA\Microsoft\Windows\Start Menu",
  "$env:ProgramData\Microsoft\Windows\Start Menu",
  "$env:APPDATA\Microsoft\Internet Explorer\Quick Launch"
)

$rows = @()
foreach ($r in $roots) {
  if (-not (Test-Path $r)) { continue }
  Get-ChildItem -Recurse -Force -Filter *.lnk $r -ErrorAction SilentlyContinue | ForEach-Object {
    try {
      $lnk = $shell.CreateShortcut($_.FullName)
      $rows += [pscustomobject]@{
        Lnk    = $_.FullName
        Target = $lnk.TargetPath
        Icon   = $lnk.IconLocation
        Args   = $lnk.Arguments
        WorkDir= $lnk.WorkingDirectory
      }
    } catch { }
  }
}

Write-Output "=== total shortcuts: $($rows.Count) ==="
Write-Output "=== shortcuts with a broken/stale Gem icon path (mingw64) ==="
$rows | Where-Object { $_.Icon -match 'mingw64' } | ForEach-Object {
  $iconPath = ($_.Icon -split ',')[0]
  [pscustomobject]@{
    Lnk        = $_.Lnk
    Icon       = $_.Icon
    IconExists = (Test-Path $iconPath)
    Target     = $_.Target
  }
} | Format-List | Out-String -Width 250

Write-Output "=== all Git-related shortcuts (target or icon mentions Git) ==="
$rows | Where-Object { $_.Target -match '\\Git\\' -or $_.Icon -match '\\Git\\' } | ForEach-Object {
  [pscustomobject]@{
    Lnk    = $_.Lnk
    Target = $_.Target
    Icon   = $_.Icon
    Args   = $_.Args
    WorkDir= $_.WorkDir
  }
} | Format-List | Out-String -Width 250
