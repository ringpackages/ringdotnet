# Minesweeper: open the cells without a mine; a number tells how many mines touch the cell; the Flag check box marks the cells that you think have a mine

load "../../avalonia.ring"
avUse()

nColumns = 9
nRows = 9
nMines = 10
aMine = list(nColumns * nRows)          # 1 = a mine
aOpen = list(nColumns * nRows)          # 1 = opened
aFlag = list(nColumns * nRows)          # 1 = flagged
aButtons = []
lOver = False
lFirst = True          # the mines are placed at the first click, so the first cell is never a mine

oWindow = avWindow("Minesweeper",380,470)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oInfo = avText("")
oInfo.FontSize = 18
oInfo.HorizontalAlignment = "Center"
oGrid = new UniformGrid()
oGrid.Columns = nColumns
oGrid.Rows = nRows
oGrid.Height = 330
for nCell = 1 to nColumns * nRows
	oButton = avButton("","click(" + nCell + ")")
	oButton {
		HorizontalAlignment = "Stretch"
		VerticalAlignment = "Stretch"
		HorizontalContentAlignment = "Center"
		VerticalContentAlignment = "Center"
		Padding = avThickness(0)
		Margin = avThickness(1)
		FontWeight = "Bold"
	}
	aButtons + oButton
	oGrid.Children.Add(oButton)
next
oFlag = new CheckBox()
oFlag.Content = "Flag mode"
oPanel {
	Children.Add(oInfo)
	Children.Add(oGrid)
	Children.Add(oFlag)
	Children.Add(avButton("New game","newGame()"))
}
newGame()

avRun(oWindow)

# --------------------------------------------------------------------------

func newGame

	for nCell = 1 to nColumns * nRows
		aMine[nCell] = 0
		aOpen[nCell] = 0
		aFlag[nCell] = 0
	next
	lOver = False
	lFirst = True
	showAll()

# the mines go to random cells that are not the first cell
func placeMines nAvoid

	nPlaced = 0
	while nPlaced < nMines
		nCell = random(nColumns * nRows - 1) + 1
		if aMine[nCell] = 0 and nCell != nAvoid
			aMine[nCell] = 1
			nPlaced++
		ok
	end

# the cells around a cell
func around nCell

	nColumn = (nCell - 1) % nColumns
	nRow = floor((nCell - 1) / nColumns)
	aNear = []
	for nDy = -1 to 1
		for nDx = -1 to 1
			if not (nDx = 0 and nDy = 0)
				nC = nColumn + nDx
				nR = nRow + nDy
				if nC >= 0 and nC < nColumns and nR >= 0 and nR < nRows
					aNear + (nR * nColumns + nC + 1)
				ok
			ok
		next
	next
	return aNear

# the number of mines around a cell
func minesAround nCell

	nCount = 0
	for nNear in around(nCell)
		nCount += aMine[nNear]
	next
	return nCount

func click nCell

	if lOver or aOpen[nCell] = 1
		return
	ok
	if oFlag.IsChecked
		aFlag[nCell] = 1 - aFlag[nCell]
		showAll()
		return
	ok
	if aFlag[nCell] = 1
		return
	ok
	if lFirst
		placeMines(nCell)
		lFirst = False
	ok
	openCell(nCell)
	if aMine[nCell] = 1
		lOver = True
	ok
	showAll()

# a cell opens; a cell with no mine around opens its neighbors too
func openCell nCell

	aStack = [nCell]
	while len(aStack) > 0
		nOne = aStack[len(aStack)]
		del(aStack,len(aStack))
		if aOpen[nOne] = 0 and aFlag[nOne] = 0
			aOpen[nOne] = 1
			if aMine[nOne] = 0 and minesAround(nOne) = 0
				for nNear in around(nOne)
					if aOpen[nNear] = 0
						aStack + nNear
					ok
				next
			ok
		ok
	end

func closedSafe

	nCount = 0
	for nCell = 1 to nColumns * nRows
		if aOpen[nCell] = 0 and aMine[nCell] = 0
			nCount++
		ok
	next
	return nCount

func isWon

	return not lFirst and not lOver and closedSafe() = 0

func showAll

	for nCell = 1 to nColumns * nRows
		oButton = aButtons[nCell]
		if aOpen[nCell] = 1
			oButton.IsEnabled = False
			if aMine[nCell] = 1
				oButton.Content = "*"
				oButton.Background = avBrush("#E63946")
			else
				nNear = minesAround(nCell)
				if nNear > 0
					oButton.Content = "" + nNear
				else
					oButton.Content = ""
				ok
			ok
		else
			oButton.IsEnabled = True
			if lOver and aMine[nCell] = 1
				oButton.Content = "*"
			but aFlag[nCell] = 1
				oButton.Content = "F"
			else
				oButton.Content = ""
			ok
		ok
	next
	nFlags = 0
	for nValue in aFlag
		nFlags += nValue
	next
	if lOver
		oInfo.Text = "Boom! Game over"
	but isWon()
		oInfo.Text = "You cleared the field!"
	else
		oInfo.Text = "Mines left: " + (nMines - nFlags)
	ok
