# A list box with several selected items: select all, none, invert; the selected items are counted

load "avalonia.ring"
avUse()

oWindow = avWindow("Multiple selection",380,360)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oList = new ListBox()
oList.SelectionMode = "Multiple"
oList.Height = 150
oList.setSelectionChangedEvent("changed()")
aNames = ["Alpha","Beta","Gamma","Delta","Epsilon","Zeta","Eta","Theta"]
for cName in aNames
	oList.Items.Add(cName)
next
oInfo = avText("")
oRow = avRow(6)
oRow {
	Children.Add(avButton("All","oList.SelectAll()"))
	Children.Add(avButton("None","oList.UnselectAll()"))
	Children.Add(avButton("Invert","invert()"))
}
oPanel {
	Children.Add(oList)
	Children.Add(oRow)
	Children.Add(oInfo)
}
changed()

avRun(oWindow)

# --------------------------------------------------------------------------

func changed

	oInfo.Text = "" + oList.SelectedItems.Count + " of " + oList.Items.Count + " selected"

# the selected items become not selected and the others selected
func invert

	aWas = []
	for cName in aNames
		aWas + oList.SelectedItems.Contains(cName)
	next
	oList.UnselectAll()
	nName = 0
	for cName in aNames
		nName++
		if not aWas[nName]
			oList.SelectedItems.Add(cName)
		ok
	next
