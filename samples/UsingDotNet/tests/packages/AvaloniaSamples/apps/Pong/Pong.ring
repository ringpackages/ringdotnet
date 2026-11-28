# Pong: you play the left paddle with W and S (or Q and A), the computer plays the right one; the ball speeds up; first to five wins

load "../../avalonia.ring"
avUse()

nWidth = 480
nHeight = 300
nPaddle = 60
nPlayerY = 120
nComputerY = 120
nBallX = 240
nBallY = 150
nSpeedX = 4
nSpeedY = 2
nPlayerScore = 0
nComputerScore = 0
lOver = False

oWindow = avWindow("Pong",nWidth + 40,nHeight + 90)
oPanel = avStack(6,12)
oWindow.Content = oPanel
oScore = avText("")
oScore.FontSize = 20
oScore.HorizontalAlignment = "Center"
oCanvas = new Canvas()
oCanvas {
	Width = nWidth
	Height = nHeight
	Background = avBrush("#0B132B")
}
oPlayer = shape(10,nPaddle,"#5BC0BE")
oComputer = shape(10,nPaddle,"#E63946")
oBall = new Ellipse()
oBall.Width = 12
oBall.Height = 12
oBall.Fill = avBrush("White")
oCanvas {
	Children.Add(oPlayer)
	Children.Add(oComputer)
	Children.Add(oBall)
}
oPanel {
	Children.Add(oScore)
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

func shape nShapeWidth, nShapeHeight, cColor

	oShape = new Rectangle()
	oShape.Width = nShapeWidth
	oShape.Height = nShapeHeight
	oShape.Fill = avBrush(cColor)
	return oShape

func keyDown cKey

	cKey = "" + cKey
	if cKey = "W" or cKey = "Q"
		nPlayerY = max(0,nPlayerY - 24)
	but cKey = "S" or cKey = "A"
		nPlayerY = min(nHeight - nPaddle,nPlayerY + 24)
	but cKey = "Space" and lOver
		nPlayerScore = 0
		nComputerScore = 0
		lOver = False
		serve(1)
	ok

# the ball goes to the center and toward a player (1 the computer, -1 the player)
func serve nDirection

	nBallX = nWidth / 2
	nBallY = nHeight / 2
	nSpeedX = 4 * nDirection
	nSpeedY = random(4) - 2

# the computer follows the ball, a little slower than the ball
func moveComputer

	nCenter = nComputerY + nPaddle / 2
	if nBallY < nCenter - 6
		nComputerY = max(0,nComputerY - 3)
	but nBallY > nCenter + 6
		nComputerY = min(nHeight - nPaddle,nComputerY + 3)
	ok

# one step of the game
func tick

	if lOver
		return
	ok
	moveComputer()
	nBallX += nSpeedX
	nBallY += nSpeedY
	if nBallY <= 0 or nBallY >= nHeight - 12
		nSpeedY = -nSpeedY
	ok
	# the left paddle is at x 10 to 20, the right one at x nWidth - 20 to nWidth - 10
	if nSpeedX < 0 and nBallX <= 20 and nBallX >= 8 and nBallY + 12 >= nPlayerY and nBallY <= nPlayerY + nPaddle
		nSpeedX = -nSpeedX * 1.1
		nSpeedY = (nBallY + 6 - (nPlayerY + nPaddle / 2)) / 8
	but nSpeedX > 0 and nBallX + 12 >= nWidth - 20 and nBallX <= nWidth - 8 and nBallY + 12 >= nComputerY and nBallY <= nComputerY + nPaddle
		nSpeedX = -nSpeedX * 1.1
		nSpeedY = (nBallY + 6 - (nComputerY + nPaddle / 2)) / 8
	ok
	if nBallX < -12
		nComputerScore++
		serve(-1)
	but nBallX > nWidth
		nPlayerScore++
		serve(1)
	ok
	if nPlayerScore >= 5 or nComputerScore >= 5
		lOver = True
	ok
	draw()

func draw

	oCanvas.SetLeft(oPlayer,10)
	oCanvas.SetTop(oPlayer,nPlayerY)
	oCanvas.SetLeft(oComputer,nWidth - 20)
	oCanvas.SetTop(oComputer,nComputerY)
	oCanvas.SetLeft(oBall,nBallX)
	oCanvas.SetTop(oBall,nBallY)
	if lOver
		if nPlayerScore >= 5
			oScore.Text = "You win! " + nPlayerScore + " : " + nComputerScore + " (press Space)"
		else
			oScore.Text = "The computer wins " + nComputerScore + " : " + nPlayerScore + " (press Space)"
		ok
	else
		oScore.Text = "" + nPlayerScore + " : " + nComputerScore
	ok
