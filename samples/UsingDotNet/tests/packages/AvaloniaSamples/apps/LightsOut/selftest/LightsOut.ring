# the checks of LightsOut.ring: run with  ring LightsOut.ring --selftest

func selfTest

	dnAssert("a game has lights on",lightsOn() >= 5,True)
	# a board with one press from the solved board is solved by the same press
	for nCell = 1 to 25
		aLights[nCell] = 0
	next
	toggleAround(13)
	dnAssert("a press in the middle changes five cells",lightsOn(),5)
	dnAssert("the middle cell is on",aLights[13],1)
	dnAssert("a neighbor is on",aLights[8],1)
	dnAssert("a far cell is off",aLights[1],0)
	nMoves = 0
	avClick(aButtons[13])
	dnAssert("the same press solves the board",lightsOn(),0)
	dnAssert("one move",nMoves,1)
	dnAssert("the text of the end",oInfo.Text,"Solved in 1 moves!")
	# a corner changes three cells
	for nCell = 1 to 25
		aLights[nCell] = 0
	next
	toggleAround(1)
	dnAssert("a corner press changes three cells",lightsOn(),3)
	# after the game is solved a press does nothing
	for nCell = 1 to 25
		aLights[nCell] = 0
	next
	press(7)
	dnAssert("no press on a solved board",nMoves,1)
	newGame()
	dnAssert("a new game resets the moves",nMoves,0)
