Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes
$root = [System.Windows.Automation.AutomationElement]::RootElement
$cls = New-Object System.Windows.Automation.PropertyCondition(
  [System.Windows.Automation.AutomationElement]::ClassNameProperty, "SysListView32")
$list = $root.FindFirst([System.Windows.Automation.TreeScope]::Descendants, $cls)
if (-not $list) { Write-Output "no list"; exit 1 }
Write-Output "list: '$($list.Current.Name)' class=$($list.Current.ClassName)"

# 1) descendants search by name
$nameCond = New-Object System.Windows.Automation.PropertyCondition(
  [System.Windows.Automation.AutomationElement]::NameProperty, "Git Bash")
$hit = $list.FindFirst([System.Windows.Automation.TreeScope]::Descendants, $nameCond)
if ($hit) {
  $r = $hit.Current.BoundingRectangle
  Write-Output ("FOUND by name: '{0}' rect x={1} y={2} w={3} h={4} type={5}" -f $hit.Current.Name, $r.X, $r.Y, $r.Width, $r.Height, $hit.Current.ControlType.ProgrammaticName)
} else { Write-Output "name search: not found" }

# 2) raw view walker children of the list
$walker = [System.Windows.Automation.TreeWalker]::RawViewWalker
$child = $walker.GetFirstChild($list)
$n = 0
while ($child -and $n -lt 60) {
  $r = $child.Current.BoundingRectangle
  Write-Output ("raw child: '{0}' class='{1}' x={2:N0} y={3:N0} w={4:N0} h={5:N0}" -f $child.Current.Name, $child.Current.ClassName, $r.X, $r.Y, $r.Width, $r.Height)
  $child = $walker.GetNextSibling($child)
  $n++
}
Write-Output "raw children walked: $n"
