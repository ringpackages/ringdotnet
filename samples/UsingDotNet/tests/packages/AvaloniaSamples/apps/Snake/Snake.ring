# Snake: the arrow keys (or W A S D) steer the snake, it grows when it eats the food and the game ends when it hits a wall or itself

load "../../avalonia.ring"
avUse()

nColumns = 20
nRows = 16
nCell = 20
aSnake = []          # [column, row] of each part, the head first
aDirection = [1,0]
aNextDirection = [1,0]
aFood = [0,0]
nScore = 0
lOver = False

oWindow = avWindow("Snake",nColumns * nCell + 40,nRows * nCell + 90)
oPanel = avStack(6,12)
oWindow.Content = oPanel
oCanvas = new Canvas()
oCanvas {
	Width = nColumns * nCell
	Height = nRows * nCell
	Background = avBrush("#1B2A1B")
}
oScore = avText("")
oScore.FontSize = 16
oPanel {
	Children.Add(oScore)
	Children.Add(oCanvas)
}
oWindow.setKeyDownEvent("keyDown(aDotNetArgs[2].Key)")
oTimer = new DispatcherTimer()
oTimer.Interval = dnStatic("System.TimeSpan","FromMilliseconds",[140])
oTimer.setTickEvent("move()")
newGame()
oTimer.Start()

avRun(oWindow)

# --------------------------------------------------------------------------

func newGame

	aSnake = [[10,8],[9,8],[8,8]]
	aDirection = [1,0]
	aNextDirection = [1,0]
	nScore = 0
	lOver = False
	placeFood()
	draw()

# the food goes to a cell that the snake does not cover
func placeFood

	while True
		aFood = [random(nColumns - 1),random(nRows - 1)]
		if not onSnake(aFood[1],aFood[2])
			exit
		ok
	end

func onSnake nColumn, nRow

	for aPart in aSnake
		if aPart[1] = nColumn and aPart[2] = nRow
			return True
		ok
	next
	return False

# the arrow keys; the snake cannot turn back on itself
func keyDown cKey

	switch cKey
	on "Left"
		turn(-1,0)
	on "A"
		turn(-1,0)
	on "Right"
		turn(1,0)
	on "D"
		turn(1,0)
	on "Up"
		turn(0,-1)
	on "W"
		turn(0,-1)
	on "Down"
		turn(0,1)
	on "S"
		turn(0,1)
	on "Space"
		if lOver
			newGame()
		ok
	off

func turn nX, nY

	if aDirection[1] + nX != 0 or aDirection[2] + nY != 0
		aNextDirection = [nX,nY]
	ok

# one step of the snake
func move

	if lOver
		return
	ok
	aDirection = aNextDirection
	nColumn = aSnake[1][1] + aDirection[1]
	nRow = aSnake[1][2] + aDirection[2]
	if nColumn < 0 or nColumn >= nColumns or nRow < 0 or nRow >= nRows or onSnake(nColumn,nRow)
		lOver = True
		draw()
		return
	ok
	insert(aSnake,0,[nColumn,nRow])
	if nColumn = aFood[1] and nRow = aFood[2]
		nScore++
		placeFood()
	else
		del(aSnake,len(aSnake))
	ok
	draw()

func square nColumn, nRow, cColor

	oSquare = new Rectangle()
	oSquare.Width = nCell - 2
	oSquare.Height = nCell - 2
	oSquare.Fill = avBrush(cColor)
	oCanvas.SetLeft(oSquare,nColumn * nCell + 1)
	oCanvas.SetTop(oSquare,nRow * nCell + 1)
	oCanvas.Children.Add(oSquare)

func draw

	oCanvas.Children.Clear()
	square(aFood[1],aFood[2],"#E63946")
	nPart = 0
	for aPart in aSnake
		nPart++
		if nPart = 1
			square(aPart[1],aPart[2],"#A7E8BD")
		else
			square(aPart[1],aPart[2],"#52B788")
		ok
	next
	if lOver
		oScore.Text = "Game over: " + nScore + " points (press Space)"
	else
		oScore.Text = "Score: " + nScore
	ok
