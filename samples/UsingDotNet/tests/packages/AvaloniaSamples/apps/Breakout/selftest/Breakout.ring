# the checks of Breakout.ring: run with  ring Breakout.ring --selftest

func selfTest

	oTimer.Stop()
	dnAssert("32 bricks",bricksLeft(),32)
	dnAssert("the start text",oInfo.Text,"Score: 0   Lives: 3")
	# the paddle moves with the keys and stops at the edges
	nBefore = nPaddleX
	keyDown("Right")
	dnAssert("the paddle moves right",nPaddleX,nBefore + 24)
	keyDown("A")
	keyDown("A")
	dnAssert("A moves it left",nPaddleX,nBefore - 24)
	for nTime = 1 to 30
		keyDown("Left")
	next
	dnAssert("the paddle stops at the left edge",nPaddleX,0)
	# the ball breaks a brick: the first brick is at 10,20 to 64,38
	nBallX = 30
	nBallY = 40
	nSpeedX = 0
	nSpeedY = -4
	tick()
	dnAssert("a brick broke",bricksLeft(),31)
	dnAssert("the score",nScore,10)
	dnAssert("the ball turned back",nSpeedY,4)
	dnAssert("the brick is not visible",aBricks[1][1].IsVisible,False)
	# the ball bounces on the paddle
	nPaddleX = 200
	nBallX = 230
	nBallY = nHeight - 22
	nSpeedX = 0
	nSpeedY = 4
	tick()
	dnAssert("the ball bounces on the paddle",nSpeedY,-4)
	# a ball that is lost costs a life
	nPaddleX = 0
	nBallX = 400
	nBallY = nHeight - 2
	nSpeedX = 0
	nSpeedY = 8
	tick()
	dnAssert("a life was lost",nLives,2)
	dnAssert("the ball is served again",nBallY,250)
	# the game ends without lives
	nLives = 1
	nBallX = 400
	nBallY = nHeight - 2
	nSpeedY = 8
	tick()
	dnAssert("the game is over",lOver,True)
	dnAssert("the text",substr(oInfo.Text,"Game over") > 0,True)
