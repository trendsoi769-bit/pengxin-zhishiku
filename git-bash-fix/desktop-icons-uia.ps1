Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes
$root = [System.Windows.Automation.AutomationElement]::RootElement

# find the desktop list view (icon container)
$cond = New-Object System.Windows.Automation.PropertyCondition(
  [System.Windows.Automation.AutomationElement]::ClassNameProperty, "SysListView32")
$lists = $root.FindAll([System.Windows.Automation.TreeScope]::Descendants, $cond)
Write-Output "desktop list views found: $($lists.Count)"

foreach ($l in $lists) {
  $items = $l.FindAll([System.Windows.Automation.TreeScope]::Children,
    [System.Windows.Automation.Condition]::TrueCondition)
  Write-Output "--- container '$($l.Current.Name)' items: $($items.Count) ---"
  foreach ($it in $items) {
    $r = $it.Current.BoundingRectangle
    $n = $it.Current.Name
    if ($n) {
      Write-Output ("{0,-40} x={1,6:N0} y={2,6:N0} w={3,5:N0} h={4,5:N0}" -f $n, $r.X, $r.Y, $r.Width, $r.Height)
    }
  }
}
