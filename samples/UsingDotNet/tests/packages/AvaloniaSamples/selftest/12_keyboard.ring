# the checks of 12_keyboard.ring: run with  ring 12_keyboard.ring --selftest
# (the events are not sent by the keyboard: the function that the event calls is called with the names of the keys)

func selfTest

	# a real key event: it goes through the event of the window to the handler
	oKey = new KeyEventArgs()
	oKey.RoutedEvent = oWindow.KeyDownEvent
	oKey.Key = "Up"
	oWindow.RaiseEvent(oKey)
	dnAssert("a key event moves the square",nY,110)
	dnAssert("the status after the key event",oInfo.Text,"The square is at 190, 110")
	nY = 120
	oCanvas.SetTop(oSquare,nY)
	keyDown("Right")
	keyDown("Right")
	keyDown("Down")
	dnAssert("two steps to the right",nX,210)
	dnAssert("one step down",nY,130)
	dnAssert("the square moved on the canvas",oCanvas.GetLeft(oSquare),210)
	dnAssert("the status",oInfo.Text,"The square is at 210, 130")
	for nStep = 1 to 40
		keyDown("Left")
	next
	dnAssert("the square stops at the left edge",nX,0)
	keyDown("Space")
	dnAssert("another key is shown",oInfo.Text,"Key: Space")
	dnAssert("another key does not move the square",oCanvas.GetLeft(oSquare),0)
	for nStep = 1 to 60
		keyDown("Down")
	next
	dnAssert("the square stops at the bottom",nY,240)
