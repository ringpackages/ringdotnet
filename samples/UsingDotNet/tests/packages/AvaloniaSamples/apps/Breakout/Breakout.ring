# Breakout: a ball breaks the bricks; the paddle follows the left and right keys (or A and D); three lives

load "../../avalonia.ring"
avUse()

nWidth = 480
nHeight = 320
nPaddleWidth = 70
nPaddleX = 205
nBallX = 240
nBallY = 250
nSpeedX = 3
nSpeedY = -4
nLives = 3
nScore = 0
nRows = 4
nColumns = 8
aBricks = []          # [shape, alive]
lOver = False

oWindow = avWindow("Breakout",nWidth + 40,nHeight + 90)
oPanel = avStack(6,12)
oWindow.Content = oPanel
oInfo = avText("")
oInfo.FontSize = 16
oCanvas = new Canvas()
oCanvas {
	Width = nWidth
	Height = nHeight
	Background = avBrush("#14213D")
}
aColors = ["#E63946","#F4A261","#E9C46A","#2A9D8F"]
for nRow = 1 to nRows
	for nColumn = 1 to nColumns
		oBrick = new Rectangle()
		oBrick.Width = 54
		oBrick.Height = 18
		oBrick.Fill = avBrush(aColors[nRow])
		oCanvas.SetLeft(oBrick,10 + (nColumn - 1) * 58)
		oCanvas.SetTop(oBrick,20 + (nRow - 1) * 24)
		oCanvas.Children.Add(oBrick)
		aBricks + [oBrick,True]
	next
next
oPaddle = new Rectangle()
oPaddle.Width = nPaddleWidth
oPaddle.Height = 10
oPaddle.Fill = avBrush("White")
oBall = new Ellipse()
oBall.Width = 10
oBall.Height = 10
oBall.Fill = avBrush("#FFD93D")
oCanvas.Children.Add(oPaddle)
oCanvas.Children.Add(oBall)
oPanel {
	Children.Add(oInfo)
	Children.Add(oCanvas)
}
oWindow.setKeyDownEvent("keyDown(aDotNetArgs[2].Key)")
oTimer = new DispatcherTimer()
oTimer.Interval = dnStatic("System.TimeSpan","FromMilliseconds",[20])
oTimer.setTickEvent("tick()")
draw()
oTimer.Start()

avRun(oWindow)

# --------------------------------------------------------------------------

func keyDown cKey

	cKey = "" + cKey
	if cKey = "Left" or cKey = "A"
		nPaddleX = max(0,nPaddleX - 24)
	but cKey = "Right" or cKey = "D"
		nPaddleX = min(nWidth - nPaddleWidth,nPaddleX + 24)
	ok

func bricksLeft

	nCount = 0
	for aBrick in aBricks
		if aBrick[2]
			nCount++
		ok
	next
	return nCount

# a brick that the ball touches breaks and the ball turns back
func hitBricks

	for nBrick = 1 to len(aBricks)
		if aBricks[nBrick][2]
			nLeft = 10 + ((nBrick - 1) % nColumns) * 58
			nTop = 20 + floor((nBrick - 1) / nColumns) * 24
			if nBallX + 10 >= nLeft and nBallX <= nLeft + 54 and nBallY + 10 >= nTop and nBallY <= nTop + 18
				aBricks[nBrick][2] = False
				aBricks[nBrick][1].IsVisible = False
				nScore += 10
				nSpeedY = -nSpeedY
				return True
			ok
		ok
	next
	return False

func tick

	if lOver
		return
	ok
	nBallX += nSpeedX
	nBallY += nSpeedY
	if nBallX <= 0 or nBallX >= nWidth - 10
		nSpeedX = -nSpeedX
	ok
	if nBallY <= 0
		nSpeedY = -nSpeedY
	ok
	hitBricks()
	if nSpeedY > 0 and nBallY + 10 >= nHeight - 20 and nBallY <= nHeight - 8 and nBallX + 10 >= nPaddleX and nBallX <= nPaddleX + nPaddleWidth
		nSpeedY = -nSpeedY
		nSpeedX = (nBallX + 5 - (nPaddleX + nPaddleWidth / 2)) / 10
	ok
	if nBallY > nHeight
		nLives--
		nBallX = nWidth / 2
		nBallY = 250
		nSpeedX = 3
		nSpeedY = -4
		if nLives = 0
			lOver = True
		ok
	ok
	if bricksLeft() = 0
		lOver = True
	ok
	draw()

func draw

	oCanvas.SetLeft(oPaddle,nPaddleX)
	oCanvas.SetTop(oPaddle,nHeight - 20)
	oCanvas.SetLeft(oBall,nBallX)
	oCanvas.SetTop(oBall,nBallY)
	if lOver and bricksLeft() = 0
		oInfo.Text = "You won! Score: " + nScore
	but lOver
		oInfo.Text = "Game over. Score: " + nScore
	else
		oInfo.Text = "Score: " + nScore + "   Lives: " + nLives
	ok
