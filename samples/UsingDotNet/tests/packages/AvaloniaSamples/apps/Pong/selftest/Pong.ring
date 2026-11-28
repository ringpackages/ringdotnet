# the checks of Pong.ring: run with  ring Pong.ring --selftest

func selfTest

	oTimer.Stop()
	dnAssert("the start score",oScore.Text,"0 : 0")
	# the paddle moves with the keys and stops at the edges
	nBefore = nPlayerY
	keyDown("S")
	dnAssert("the paddle moves down",nPlayerY,nBefore + 24)
	keyDown("W")
	keyDown("W")
	dnAssert("the paddle moves up",nPlayerY,nBefore - 24)
	for nTime = 1 to 20
		keyDown("W")
	next
	dnAssert("the paddle stops at the top",nPlayerY,0)
	for nTime = 1 to 30
		keyDown("S")
	next
	dnAssert("the paddle stops at the bottom",nPlayerY,nHeight - nPaddle)
	# the ball bounces on a wall
	nBallX = 240
	nBallY = 1
	nSpeedX = 4
	nSpeedY = -2
	tick()
	dnAssert("the ball bounces on the top wall",nSpeedY,2)
	# the ball bounces on the paddle of the player
	nPlayerY = 100
	nBallX = 22
	nBallY = 120
	nSpeedX = -4
	nSpeedY = 0
	tick()
	dnAssert("the ball bounces on the paddle",nSpeedX > 0,True)
	dnAssert("and speeds up",nSpeedX > 4,True)
	# a ball that passes the paddle gives a point to the computer
	nPlayerY = 200
	nBallX = 30
	nBallY = 20
	nSpeedX = -60
	nSpeedY = 0
	tick()
	dnAssert("the computer scores",nComputerScore,1)
	dnAssert("the ball is served again",nBallX,nWidth / 2)
	# a ball that passes the computer gives a point to the player
	nComputerY = 250
	nBallX = nWidth - 30
	nBallY = 20
	nSpeedX = 40
	nSpeedY = 0
	tick()
	dnAssert("the player scores",nPlayerScore,1)
	# five points end the game
	nPlayerScore = 4
	nComputerY = 250
	nBallX = nWidth - 30
	nBallY = 20
	nSpeedX = 40
	nSpeedY = 0
	tick()
	dnAssert("the game is over",lOver,True)
	dnAssert("the text says who won",substr(oScore.Text,"You win") > 0,True)
	keyDown("Space")
	dnAssert("space starts a new game",lOver,False)
	dnAssert("the score is zero again",nPlayerScore + nComputerScore,0)
	# a real key event of the window
	nBefore = nPlayerY
	oKey = new KeyEventArgs()
	oKey.RoutedEvent = oWindow.KeyDownEvent
	oKey.Key = "S"
	oWindow.RaiseEvent(oKey)
	dnAssert("a key event moved the paddle",nPlayerY,min(nHeight - nPaddle,nBefore + 24))
