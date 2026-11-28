# the checks of Snake.ring: run with  ring Snake.ring --selftest

func selfTest

	oTimer.Stop()
	newGame()
	dnAssert("three parts",len(aSnake),3)
	dnAssert("the canvas shows the food and the snake",oCanvas.Children.Count,4)
	# the snake moves right
	aFood = [0,0]
	move()
	dnAssert("the head moved",aSnake[1][1],11)
	dnAssert("the length is the same",len(aSnake),3)
	# it cannot turn back
	keyDown("Left")
	move()
	dnAssert("no turn back on itself",aSnake[1][1],12)
	# a turn up
	keyDown("Up")
	move()
	dnAssert("the snake turned up",aSnake[1][2],7)
	# food in front: the snake eats and grows
	aFood = [12,6]
	move()
	dnAssert("the snake ate the food",nScore,1)
	dnAssert("the snake is longer",len(aSnake),4)
	dnAssert("new food was placed",aFood[1] != 12 or aFood[2] != 6,True)
	# the real key event of the window
	oKey = new KeyEventArgs()
	oKey.RoutedEvent = oWindow.KeyDownEvent
	oKey.Key = "Right"
	oWindow.RaiseEvent(oKey)
	move()
	dnAssert("a key event of the window turned the snake",aSnake[1][1],13)
	# a wall ends the game
	aFood = [0,0]
	for nStep = 1 to 30
		move()
	next
	dnAssert("the game is over at the wall",lOver,True)
	dnAssert("the text says so",substr(oScore.Text,"Game over") > 0,True)
	keyDown("Space")
	dnAssert("space starts a new game",lOver,False)
	dnAssert("the score is zero again",nScore,0)
