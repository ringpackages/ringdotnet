# Tic-tac-toe: two players, or you against the computer (it wins when it can, blocks when it must, then takes the center, a corner, any cell)

load "../../avalonia.ring"
avUse()

aBoard = list(9)
cTurn = "X"
lOver = False
aLines = [[1,2,3],[4,5,6],[7,8,9],[1,4,7],[2,5,8],[3,6,9],[1,5,9],[3,5,7]]

oWindow = avWindow("Tic-tac-toe",320,420)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oStatus = avText("X to play")
oStatus.FontSize = 20
oStatus.HorizontalAlignment = "Center"
oGrid = new UniformGrid()
oGrid.Columns = 3
oGrid.Rows = 3
oGrid.Height = 280
aCells = []
for nCell = 1 to 9
	oCell = avButton("","play(" + nCell + ")")
	oCell {
		HorizontalAlignment = "Stretch"
		VerticalAlignment = "Stretch"
		HorizontalContentAlignment = "Center"
		VerticalContentAlignment = "Center"
		FontSize = 40
		Margin = avThickness(3)
	}
	aCells + oCell
	oGrid.Children.Add(oCell)
next
oComputer = new CheckBox()
oComputer.Content = "Play against the computer (O)"
oPanel {
	Children.Add(oStatus)
	Children.Add(oGrid)
	Children.Add(oComputer)
	Children.Add(avButton("New game","newGame()"))
}
newGame()

avRun(oWindow)

# --------------------------------------------------------------------------

func newGame

	for nCell = 1 to 9
		aBoard[nCell] = ""
		aCells[nCell].Content = ""
		aCells[nCell].IsEnabled = True
	next
	cTurn = "X"
	lOver = False
	oStatus.Text = "X to play"

# the player of the turn takes a cell
func play nCell

	if lOver or aBoard[nCell] != ""
		return
	ok
	aBoard[nCell] = cTurn
	aCells[nCell].Content = cTurn
	cWinner = winner()
	if cWinner != ""
		lOver = True
		oStatus.Text = cWinner + " wins!"
		return
	ok
	if full()
		lOver = True
		oStatus.Text = "A draw"
		return
	ok
	if cTurn = "X"
		cTurn = "O"
	else
		cTurn = "X"
	ok
	oStatus.Text = cTurn + " to play"
	if cTurn = "O" and oComputer.IsChecked
		play(computerMove())
	ok

# "X" or "O" when a player has a line, "" when nobody has
func winner

	for aLine in aLines
		cFirst = aBoard[aLine[1]]
		if cFirst != "" and cFirst = aBoard[aLine[2]] and cFirst = aBoard[aLine[3]]
			return cFirst
		ok
	next
	return ""

func full

	for nCell = 1 to 9
		if aBoard[nCell] = ""
			return False
		ok
	next
	return True

# the cell where a player completes a line (0 when there is none)
func completing cPlayer

	for aLine in aLines
		nMine = 0
		nFree = 0
		for nCell in aLine
			if aBoard[nCell] = cPlayer
				nMine++
			but aBoard[nCell] = ""
				nFree = nCell
			ok
		next
		if nMine = 2 and nFree > 0
			return nFree
		ok
	next
	return 0

func computerMove

	nCell = completing("O")
	if nCell = 0
		nCell = completing("X")
	ok
	if nCell = 0 and aBoard[5] = ""
		nCell = 5
	ok
	if nCell = 0
		for nCorner in [1,3,7,9]
			if aBoard[nCorner] = ""
				return nCorner
			ok
		next
	ok
	if nCell = 0
		for nAny = 1 to 9
			if aBoard[nAny] = ""
				return nAny
			ok
		next
	ok
	return nCell
