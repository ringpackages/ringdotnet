# Notepad: a text editor with a menu (new, open, save, quit; cut, find; word wrap), a status bar and a find box; files are read and written with Ring

load "../../avalonia.ring"
avUse()

cFile = ""          # the file of the text ("" for a new text)
lChanged = False
nFindAt = 0

oWindow = avWindow("Notepad",640,460)
oDock = new DockPanel()
oWindow.Content = oDock
oMenu = new Menu()
oFileMenu = menu("File")
oNew = item("New","newText()")
oOpen = item("Open sample.txt","openFile()")
oSave = item("Save","saveFile()")
oWrap = item("Word wrap","toggleWrap()")
oFileMenu.Items.Add(oNew)
oFileMenu.Items.Add(oOpen)
oFileMenu.Items.Add(oSave)
oViewMenu = menu("View")
oViewMenu.Items.Add(oWrap)
oMenu.Items.Add(oFileMenu)
oMenu.Items.Add(oViewMenu)
oDock.SetDock(oMenu,"Top")
oStatus = avText("")
oStatus.Margin = avThickness(6)
oDock.SetDock(oStatus,"Bottom")
oFindRow = avRow(6)
oFindRow.Margin = avThickness(6)
oFind = new TextBox()
oFind.Width = 200
oFind.Watermark = "Find"
oFindRow {
	Children.Add(oFind)
	Children.Add(avButton("Find next","findNext()"))
}
oDock.SetDock(oFindRow,"Bottom")
oEditor = new TextBox()
oEditor {
	AcceptsReturn = True
	TextWrapping = "NoWrap"
	setTextChangedEvent("edited()")
}
oDock {
	Children.Add(oMenu)
	Children.Add(oStatus)
	Children.Add(oFindRow)
	Children.Add(oEditor)
}
updateStatus()

avRun(oWindow)

# --------------------------------------------------------------------------

func menu cHeader

	oItem = new MenuItem()
	oItem.Header = cHeader
	return oItem

func item cHeader, cCode

	oItem = new MenuItem()
	oItem.Header = cHeader
	oItem.setClickEvent(cCode)
	return oItem

func textOf

	cText = oEditor.Text
	if isstring(cText)
		return cText
	ok
	return ""

func edited

	lChanged = True
	updateStatus()

func updateStatus

	if not isobject(oStatus)
		return
	ok
	cText = textOf()
	nLines = 0
	if cText != ""
		nLines = len(str2list(cText))
	ok
	cName = cFile
	if cName = ""
		cName = "(new)"
	ok
	cMark = ""
	if lChanged
		cMark = " *"
	ok
	oStatus.Text = cName + cMark + "   " + len(cText) + " characters, " + nLines + " lines"

func newText

	oEditor.Text = ""
	cFile = ""
	lChanged = False
	updateStatus()

func openFile

	if fexists("sample.txt")
		oEditor.Text = read("sample.txt")
		cFile = "sample.txt"
		lChanged = False
	else
		oStatus.Text = "sample.txt was not found"
		return
	ok
	updateStatus()

func saveFile

	if cFile = ""
		cFile = "notes.txt"
	ok
	write(cFile,textOf())
	lChanged = False
	updateStatus()

func toggleWrap

	if oEditor.TextWrapping = "Wrap"
		oEditor.TextWrapping = "NoWrap"
	else
		oEditor.TextWrapping = "Wrap"
	ok

# the next place where the text of the find box is (from the position after the last one); the text is selected
func findNext

	cWhat = oFind.Text
	if not isstring(cWhat) or cWhat = ""
		return
	ok
	cText = lower(textOf())
	nAt = 0
	nSize = len(cText)
	nWant = len(cWhat)
	for nPos = nFindAt + 1 to nSize - nWant + 1
		if substr(cText,nPos,nWant) = lower(cWhat)
			nAt = nPos
			exit
		ok
	next
	if nAt = 0
		nFindAt = 0
		oStatus.Text = "Not found"
		return
	ok
	nFindAt = nAt
	oEditor.SelectionStart = nAt - 1
	oEditor.SelectionEnd = nAt - 1 + nWant
	oStatus.Text = "Found at " + nAt
