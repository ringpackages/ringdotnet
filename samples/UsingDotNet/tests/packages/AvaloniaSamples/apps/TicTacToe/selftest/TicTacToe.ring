# the checks of TicTacToe.ring: run with  ring TicTacToe.ring --selftest

func selfTest

	dnAssert("nine cells",len(aCells),9)
	dnAssert("X starts",oStatus.Text,"X to play")
	for nCell in [1,4,2,5,3]
		avClick(aCells[nCell])
	next
	dnAssert("X wins with the top row",oStatus.Text,"X wins!")
	dnAssert("the cell shows its player",aCells[1].Content,"X")
	avClick(aCells[9])
	dnAssert("a cell does not change after the game is over",aCells[9].Content,"")
	newGame()
	dnAssert("a new game starts again",oStatus.Text,"X to play")
	dnAssert("the cells are empty",aCells[1].Content,"")
	# a draw
	for nCell in [1,2,3,5,4,6,8,7,9]
		avClick(aCells[nCell])
	next
	dnAssert("a draw",oStatus.Text,"A draw")
	# against the computer: X takes a corner, the computer takes the center
	newGame()
	oComputer.IsChecked = True
	avClick(aCells[1])
	dnAssert("the computer takes the center",aBoard[5],"O")
	avClick(aCells[2])
	dnAssert("the computer blocks the line 1 2 3",aBoard[3],"O")
	dnAssert("it is the turn of X again",oStatus.Text,"X to play")
	oComputer.IsChecked = False
