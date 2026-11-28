# the checks of Game2048.ring: run with  ring Game2048.ring --selftest

func selfTest

	dnAssert("two tiles at the start",16 - count(0),2)
	# a line slides and joins
	dnAssert("2 2 4 0 slides to 4 4 0 0",flat(slideLine([2,2,4,0])[1]),"4,4,0,0")
	dnAssert("the points of the join",slideLine([2,2,4,0])[2],4)
	dnAssert("2 2 2 2 gives 4 4",flat(slideLine([2,2,2,2])[1]),"4,4,0,0")
	dnAssert("a tile joins once in a move",flat(slideLine([4,2,2,0])[1]),"4,4,0,0")
	dnAssert("gaps close",flat(slideLine([0,2,0,4])[1]),"2,4,0,0")
	# a board and a move
	lSpawn = False
	setBoard([2,0,0,2, 0,0,0,0, 4,4,0,0, 0,0,0,0])
	move("Left")
	dnAssert("the first row joined",aBoard[1],4)
	dnAssert("the third row joined",aBoard[9],8)
	dnAssert("the score",nScore,12)
	setBoard([2,0,0,2, 0,0,0,0, 0,0,0,0, 0,0,0,2])
	move("Down")
	dnAssert("tiles slide down",aBoard[13],2)
	dnAssert("tiles that meet join",aBoard[16],4)
	lSpawn = False
	# the keys of the window
	pressKey("D")
	dnAssert("a key moved the tiles to the right",aBoard[16] + aBoard[15],6)
	# the end of the game
	setBoard([2,4,2,4, 4,2,4,2, 2,4,2,4, 4,2,4,2])
	dnAssert("no move is possible",canMove(),False)
	showAll()
	dnAssert("the text of the end",substr(oInfo.Text,"Game over") > 0,True)
	setBoard([1024,1024,0,0, 0,0,0,0, 0,0,0,0, 0,0,0,0])
	move("Left")
	dnAssert("2048 is reached",highest(),2048)

# the board from a list
func setBoard aValues

	for nCell = 1 to 16
		aBoard[nCell] = aValues[nCell]
	next
	nScore = 0

# the number of cells that have a value
func count nValue

	nCount = 0
	for nCell in aBoard
		if nCell = nValue
			nCount++
		ok
	next
	return nCount

func flat aList

	cText = ""
	for nValue in aList
		if cText != ""
			cText += ","
		ok
		cText += nValue
	next
	return cText

# a key event of the window, as the keyboard sends it
func pressKey cName

	oKey = new KeyEventArgs()
	oKey.RoutedEvent = oWindow.KeyDownEvent
	oKey.Key = cName
	oWindow.RaiseEvent(oKey)
