# 2048: the arrow keys (or W A S D) slide the tiles; two equal tiles that meet join into one; reach 2048

load "../../avalonia.ring"
avUse()

aBoard = list(16)          # 0 is an empty cell
aTiles = []
nScore = 0
lSpawn = True          # a new tile appears after a move (the checks turn this off)
aColors = ["#CDC1B4","#EEE4DA","#EDE0C8","#F2B179","#F59563","#F67C5F","#F65E3B","#EDCF72","#EDCC61","#EDC850","#EDC53F","#EDC22E"]

oWindow = avWindow("2048",360,460)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oInfo = avText("")
oInfo.FontSize = 20
oInfo.HorizontalAlignment = "Center"
oGrid = new UniformGrid()
oGrid.Columns = 4
oGrid.Rows = 4
oGrid.Height = 320
oGrid.Background = avBrush("#BBADA0")
for nCell = 1 to 16
	oTile = new Border()
	oTile.Margin = avThickness(4)
	oTile.CornerRadius = (new CornerRadius).Parse("6")
	oLabel = avText("")
	oLabel.FontSize = 28
	oLabel.FontWeight = "Bold"
	oLabel.HorizontalAlignment = "Center"
	oLabel.VerticalAlignment = "Center"
	oTile.Child = oLabel
	aTiles + oTile
	oGrid.Children.Add(oTile)
next
oPanel {
	Children.Add(oInfo)
	Children.Add(oGrid)
	Children.Add(avButton("New game","newGame()"))
}
oWindow.setKeyDownEvent("keyDown(aDotNetArgs[2].Key)")
newGame()

avRun(oWindow)

# --------------------------------------------------------------------------

func newGame

	for nCell = 1 to 16
		aBoard[nCell] = 0
	next
	nScore = 0
	addTile()
	addTile()
	showAll()

# a 2 (or a 4 now and then) in an empty cell
func addTile

	if not lSpawn
		return
	ok
	aEmpty = []
	for nCell = 1 to 16
		if aBoard[nCell] = 0
			aEmpty + nCell
		ok
	next
	if len(aEmpty) = 0
		return
	ok
	nValue = 2
	if random(9) = 0
		nValue = 4
	ok
	aBoard[aEmpty[random(len(aEmpty) - 1) + 1]] = nValue

# a line of four cells slides to the left: [values, the points that the joins gave]
func slideLine aLine

	aValues = []
	for nValue in aLine
		if nValue > 0
			aValues + nValue
		ok
	next
	aResult = []
	nPoints = 0
	nPosition = 1
	while nPosition <= len(aValues)
		if nPosition < len(aValues) and aValues[nPosition] = aValues[nPosition + 1]
			aResult + (aValues[nPosition] * 2)
			nPoints += aValues[nPosition] * 2
			nPosition += 2
		else
			aResult + aValues[nPosition]
			nPosition++
		ok
	end
	while len(aResult) < 4
		aResult + 0
	end
	return [aResult,nPoints]

# a move in a direction: left, right, up or down; true when something moved
func move cDirection

	lMoved = False
	for nLine = 1 to 4
		aLine = lineCells(nLine,cDirection)
		aValues = []
		for nCell in aLine
			aValues + aBoard[nCell]
		next
		aSlid = slideLine(aValues)
		nIndex = 0
		for nCell in aLine
			nIndex++
			if aBoard[nCell] != aSlid[1][nIndex]
				lMoved = True
			ok
			aBoard[nCell] = aSlid[1][nIndex]
		next
		nScore += aSlid[2]
	next
	if lMoved
		addTile()
	ok
	showAll()
	return lMoved

# the four cells of a line in the order that they slide (the first cell is where the tiles go)
func lineCells nLine, cDirection

	aCells = []
	for nStep = 0 to 3
		switch cDirection
		on "Left"
			aCells + ((nLine - 1) * 4 + nStep + 1)
		on "Right"
			aCells + ((nLine - 1) * 4 + 4 - nStep)
		on "Up"
			aCells + (nStep * 4 + nLine)
		on "Down"
			aCells + ((3 - nStep) * 4 + nLine)
		off
	next
	return aCells

func keyDown cKey

	cKey = "" + cKey
	# the arrow keys, or W A S D
	aNames = [["Left","A"],["Right","D"],["Up","W"],["Down","S"]]
	for aName in aNames
		if cKey = aName[1] or cKey = aName[2]
			move(aName[1])
		ok
	next

func highest

	nHighest = 0
	for nValue in aBoard
		nHighest = max(nHighest,nValue)
	next
	return nHighest

func canMove

	for nCell = 1 to 16
		if aBoard[nCell] = 0
			return True
		ok
		if nCell % 4 != 0 and aBoard[nCell] = aBoard[nCell + 1]
			return True
		ok
		if nCell <= 12 and aBoard[nCell] = aBoard[nCell + 4]
			return True
		ok
	next
	return False

func showAll

	for nCell = 1 to 16
		nValue = aBoard[nCell]
		nColor = 1
		if nValue > 0
			nColor = min(12,floor(log(nValue) / log(2)) + 1)
		ok
		aTiles[nCell].Background = avBrush(aColors[nColor])
		if nValue > 0
			aTiles[nCell].Child.Text = "" + nValue
		else
			aTiles[nCell].Child.Text = ""
		ok
	next
	if highest() >= 2048
		oInfo.Text = "2048! Score: " + nScore
	but not canMove()
		oInfo.Text = "Game over. Score: " + nScore
	else
		oInfo.Text = "Score: " + nScore
	ok
