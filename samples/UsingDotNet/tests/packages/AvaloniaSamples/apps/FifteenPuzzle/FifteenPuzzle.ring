# Fifteen puzzle: slide the tiles into the empty cell to put the numbers in order

load "../../avalonia.ring"
avUse()

aBoard = list(16)          # 0 is the empty cell
aButtons = []
nMoves = 0

oWindow = avWindow("Fifteen puzzle",340,430)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oInfo = avText("")
oInfo.FontSize = 18
oInfo.HorizontalAlignment = "Center"
oGrid = new UniformGrid()
oGrid.Columns = 4
oGrid.Rows = 4
oGrid.Height = 290
for nCell = 1 to 16
	oButton = avButton("","slide(" + nCell + ")")
	oButton {
		HorizontalAlignment = "Stretch"
		VerticalAlignment = "Stretch"
		HorizontalContentAlignment = "Center"
		VerticalContentAlignment = "Center"
		FontSize = 26
		Margin = avThickness(3)
	}
	aButtons + oButton
	oGrid.Children.Add(oButton)
next
oPanel {
	Children.Add(oInfo)
	Children.Add(oGrid)
	Children.Add(avButton("Shuffle","shuffle()"))
}
solved()
shuffle()

avRun(oWindow)

# --------------------------------------------------------------------------

# the tiles in order
func solved

	for nCell = 1 to 15
		aBoard[nCell] = nCell
	next
	aBoard[16] = 0
	nMoves = 0
	showAll()

func emptyCell

	return find(aBoard,0)

# the cells that touch a cell (the same row or the same column, one step away)
func isNear nCell, nOther

	nColumn = (nCell - 1) % 4
	nRow = floor((nCell - 1) / 4)
	nOtherColumn = (nOther - 1) % 4
	nOtherRow = floor((nOther - 1) / 4)
	return fabs(nColumn - nOtherColumn) + fabs(nRow - nOtherRow) = 1

# a tile slides into the empty cell when it touches it
func slide nCell

	nEmpty = emptyCell()
	if isNear(nCell,nEmpty)
		aBoard[nEmpty] = aBoard[nCell]
		aBoard[nCell] = 0
		nMoves++
		showAll()
	ok

# the board is shuffled by 200 legal slides, so that it can always be solved
func shuffle

	solved()
	for nTime = 1 to 200
		nEmpty = emptyCell()
		aNear = []
		for nCell = 1 to 16
			if isNear(nCell,nEmpty)
				aNear + nCell
			ok
		next
		nChosen = aNear[random(len(aNear) - 1) + 1]
		aBoard[nEmpty] = aBoard[nChosen]
		aBoard[nChosen] = 0
	next
	nMoves = 0
	showAll()

func isSolved

	for nCell = 1 to 15
		if aBoard[nCell] != nCell
			return False
		ok
	next
	return True

func showAll

	for nCell = 1 to 16
		if aBoard[nCell] = 0
			aButtons[nCell].Content = ""
			aButtons[nCell].IsVisible = False
		else
			aButtons[nCell].Content = "" + aBoard[nCell]
			aButtons[nCell].IsVisible = True
		ok
	next
	if isSolved()
		oInfo.Text = "Solved in " + nMoves + " moves!"
	else
		oInfo.Text = "Moves: " + nMoves
	ok
