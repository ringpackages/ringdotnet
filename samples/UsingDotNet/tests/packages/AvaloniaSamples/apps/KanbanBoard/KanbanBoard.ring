# A kanban board: three columns (To do, Doing, Done) with cards; add a card, move the selected card to the next or the previous column

load "../../avalonia.ring"
avUse()

aNames = ["To do","Doing","Done"]
aColumns = [["Write the report","Fix the bug"],["Review the code"],["Plan the week"]]
aLists = []
nActive = 0          # the column of the selected card

oWindow = avWindow("Kanban board",640,420)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oGrid = new Grid()
oGrid.ColumnDefinitions = (new ColumnDefinitions).Parse("*,*,*")
oGrid.Height = 250
for nColumn = 1 to 3
	oColumn = avStack(4,4)
	oColumn.Children.Add(avText(aNames[nColumn]))
	oList = new ListBox()
	oList.Height = 215
	oList.setSelectionChangedEvent("selected(" + nColumn + ")")
	oColumn.Children.Add(oList)
	oGrid.SetColumn(oColumn,nColumn - 1)
	oGrid.Children.Add(oColumn)
	aLists + oList
next
oNew = new TextBox()
oNew.Watermark = "A new card for To do"
oNew.Width = 220
oRow = avRow(6)
oRow {
	Children.Add(oNew)
	Children.Add(avButton("Add","addCard()"))
	Children.Add(avButton("<","moveCard(-1)"))
	Children.Add(avButton(">","moveCard(1)"))
	Children.Add(avButton("Delete","deleteCard()"))
}
oInfo = avText("")
oPanel {
	Children.Add(oGrid)
	Children.Add(oRow)
	Children.Add(oInfo)
}
showAll()

avRun(oWindow)

# --------------------------------------------------------------------------

func showAll

	for nColumn = 1 to 3
		aLists[nColumn].Items.Clear()
		for cCard in aColumns[nColumn]
			aLists[nColumn].Items.Add(cCard)
		next
	next
	oInfo.Text = "" + len(aColumns[1]) + " to do, " + len(aColumns[2]) + " doing, " + len(aColumns[3]) + " done"

# a card was selected: the other columns have no selection
func selected nColumn

	if aLists[nColumn].SelectedIndex < 0
		return
	ok
	nActive = nColumn
	for nOther = 1 to 3
		if nOther != nColumn and aLists[nOther].SelectedIndex >= 0
			aLists[nOther].UnselectAll()
		ok
	next

func addCard

	cText = oNew.Text
	if isstring(cText) and trim(cText) != ""
		aColumns[1] + trim(cText)
		oNew.Text = ""
		showAll()
	ok

# the selected card moves to the next column (1) or the previous one (-1)
func moveCard nStep

	if nActive = 0
		return
	ok
	nCard = aLists[nActive].SelectedIndex + 1
	nTarget = nActive + nStep
	if nCard < 1 or nTarget < 1 or nTarget > 3
		return
	ok
	cCard = aColumns[nActive][nCard]
	del(aColumns[nActive],nCard)
	aColumns[nTarget] + cCard
	nActive = 0
	showAll()

func deleteCard

	if nActive = 0
		return
	ok
	nCard = aLists[nActive].SelectedIndex + 1
	if nCard >= 1
		del(aColumns[nActive],nCard)
		nActive = 0
		showAll()
	ok
