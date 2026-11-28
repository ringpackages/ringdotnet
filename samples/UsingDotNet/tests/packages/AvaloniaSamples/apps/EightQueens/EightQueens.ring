# Eight queens: a chess board where the program finds every way to put eight queens that do not attack each other; browse the 92 solutions

load "../../avalonia.ring"
avUse()

nSize = 8
aSolutions = []          # each solution is a list of the columns of the queens, one for each row
nCurrent = 1

oWindow = avWindow("Eight queens",420,520)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oInfo = avText("")
oInfo.FontSize = 18
oInfo.HorizontalAlignment = "Center"
oBoard = new UniformGrid()
oBoard.Columns = nSize
oBoard.Rows = nSize
oBoard.Width = 360
oBoard.Height = 360
aSquares = []
for nSquare = 1 to nSize * nSize
	nRow = floor((nSquare - 1) / nSize)
	nColumn = (nSquare - 1) % nSize
	oSquare = new Border()
	if (nRow + nColumn) % 2 = 0
		oSquare.Background = avBrush("#F0D9B5")
	else
		oSquare.Background = avBrush("#B58863")
	ok
	oText = avText("")
	oText.FontSize = 30
	oText.HorizontalAlignment = "Center"
	oText.VerticalAlignment = "Center"
	oSquare.Child = oText
	aSquares + oSquare
	oBoard.Children.Add(oSquare)
next
oBar = avRow(8)
oBar.HorizontalAlignment = "Center"
oBar {
	Children.Add(avButton("Previous","previousSolution()"))
	Children.Add(avButton("Next","nextSolution()"))
}
oPanel {
	Children.Add(oInfo)
	Children.Add(oBoard)
	Children.Add(oBar)
}
solve(1,[])
showSolution()

avRun(oWindow)

# --------------------------------------------------------------------------

# a queen in a column of the next row is safe when no queen of the rows above is in its column or on a diagonal
func isSafe aQueens, nColumn

	nRow = len(aQueens) + 1
	for nOther = 1 to len(aQueens)
		if aQueens[nOther] = nColumn or fabs(aQueens[nOther] - nColumn) = nRow - nOther
			return False
		ok
	next
	return True

# the rows are filled one after the other; a full board is a solution
func solve nRow, aQueens

	if nRow > nSize
		aSolutions + aQueens
		return
	ok
	for nColumn = 1 to nSize
		if isSafe(aQueens,nColumn)
			aNext = aQueens
			aNext + nColumn
			solve(nRow + 1,aNext)
		ok
	next

func showSolution

	aQueens = aSolutions[nCurrent]
	for nSquare = 1 to nSize * nSize
		aSquares[nSquare].Child.Text = ""
	next
	for nRow = 1 to nSize
		aSquares[(nRow - 1) * nSize + aQueens[nRow]].Child.Text = "Q"
	next
	oInfo.Text = "Solution " + nCurrent + " of " + len(aSolutions)

func nextSolution

	nCurrent++
	if nCurrent > len(aSolutions)
		nCurrent = 1
	ok
	showSolution()

func previousSolution

	nCurrent--
	if nCurrent < 1
		nCurrent = len(aSolutions)
	ok
	showSolution()
