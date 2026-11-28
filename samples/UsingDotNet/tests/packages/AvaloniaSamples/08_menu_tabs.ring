# A menu with commands (the Click event of a menu item) and a tab control

load "avalonia.ring"
avUse()

oWindow = avWindow("Menu and tabs",460,300)
oDock = new DockPanel()
oWindow.Content = oDock

oMenu = new Menu()
oFile = menuItem("File","")
oNew = menuItem("New note","newNote()")
oClear = menuItem("Clear notes","clearNotes()")
oFile.Items.Add(oNew)
oFile.Items.Add(oClear)
oHelp = menuItem("Help","")
oAbout = menuItem("About","about()")
oHelp.Items.Add(oAbout)
oMenu.Items.Add(oFile)
oMenu.Items.Add(oHelp)
oDock.SetDock(oMenu,"Top")

oStatus = avText("Ready")
oStatus.Margin = avThickness(6)
oDock.SetDock(oStatus,"Bottom")

oTabs = new TabControl()
oNotes = new TabItem()
oNotes.Header = "Notes"
oNoteList = new ListBox()
oNotes.Content = oNoteList
oInfo = new TabItem()
oInfo.Header = "Info"
oInfo.Content = avText("Use the File menu to add notes.")
oTabs.Items.Add(oNotes)
oTabs.Items.Add(oInfo)
oDock {
	Children.Add(oMenu)
	Children.Add(oStatus)
	Children.Add(oTabs)
}

nNotes = 0
avRun(oWindow)

# --------------------------------------------------------------------------

# a menu item with a header and Ring code for its Click event
func menuItem cHeader, cCode

	oItem = new MenuItem()
	oItem.Header = cHeader
	if cCode != ""
		oItem.setClickEvent(cCode)
	ok
	return oItem

func newNote

	nNotes++
	oNoteList.Items.Add("Note " + nNotes)
	oTabs.SelectedIndex = 0
	oStatus.Text = "Added note " + nNotes

func clearNotes

	oNoteList.Items.Clear()
	nNotes = 0
	oStatus.Text = "Notes cleared"

func about

	oTabs.SelectedIndex = 1
	oStatus.Text = "A menu, a list and tabs"
