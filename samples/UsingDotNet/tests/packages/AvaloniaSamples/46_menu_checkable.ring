# A menu with items that can be checked: check boxes (View) and a group of radio items (Size); the status shows the choices

load "avalonia.ring"
avUse()

oWindow = avWindow("Checkable menu",420,260)
oDock = new DockPanel()
oWindow.Content = oDock
oMenu = new Menu()
oView = new MenuItem()
oView.Header = "View"
oToolbar = checkItem("Toolbar",True)
oStatusBar = checkItem("Status bar",True)
oGrid = checkItem("Grid lines",False)
oView.Items.Add(oToolbar)
oView.Items.Add(oStatusBar)
oView.Items.Add(oGrid)
oSize = new MenuItem()
oSize.Header = "Size"
oSmall = radioItem("Small","size")
oMedium = radioItem("Medium","size")
oLarge = radioItem("Large","size")
oMedium.IsChecked = True
oSize.Items.Add(oSmall)
oSize.Items.Add(oMedium)
oSize.Items.Add(oLarge)
oMenu.Items.Add(oView)
oMenu.Items.Add(oSize)
oDock.SetDock(oMenu,"Top")
oInfo = avText("")
oInfo.Margin = avThickness(12)
oDock {
	Children.Add(oMenu)
	Children.Add(oInfo)
}
changed()

avRun(oWindow)

# --------------------------------------------------------------------------

func checkItem cHeader, lChecked

	oItem = new MenuItem()
	oItem.Header = cHeader
	oItem.ToggleType = "CheckBox"
	oItem.IsChecked = lChecked
	oItem.setClickEvent("changed()")
	return oItem

func radioItem cHeader, cGroup

	oItem = new MenuItem()
	oItem.Header = cHeader
	oItem.ToggleType = "Radio"
	oItem.GroupName = cGroup
	oItem.setClickEvent("changed()")
	return oItem

func changed

	if not isobject(oInfo)
		return
	ok
	cText = ""
	for oItem in [oToolbar,oStatusBar,oGrid]
		if oItem.IsChecked
			cText += oItem.Header + ", "
		ok
	next
	cSize = "none"
	for oItem in [oSmall,oMedium,oLarge]
		if oItem.IsChecked
			cSize = oItem.Header
		ok
	next
	oInfo.Text = "Shown: " + cText + "size: " + cSize
