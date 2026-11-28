# the checks of FifteenPuzzle.ring: run with  ring FifteenPuzzle.ring --selftest

func selfTest

	dnAssert("the board has the tiles 1 to 15 and the empty cell",len(aBoard),16)
	nSum = 0
	for nValue in aBoard
		nSum += nValue
	next
	dnAssert("the tiles are all there after the shuffle",nSum,120)
	solved()
	dnAssert("the solved board",isSolved(),True)
	dnAssert("the text",oInfo.Text,"Solved in 0 moves!")
	dnAssert("the empty cell is the last one",emptyCell(),16)
	avClick(aButtons[1])
	dnAssert("a tile far from the empty cell does not move",aBoard[1],1)
	avClick(aButtons[15])
	dnAssert("the tile next to the empty cell slides",aBoard[16],15)
	dnAssert("and leaves its cell empty",aBoard[15],0)
	dnAssert("a move is counted",nMoves,1)
	dnAssert("the board is not solved any more",isSolved(),False)
	slide(16)
	dnAssert("the tile slides back",isSolved(),True)
	dnAssert("two moves",nMoves,2)
	dnAssert("the empty cell is not visible",aButtons[16].IsVisible,False)
	dnAssert("touching cells",isNear(1,2) and isNear(1,5) and not isNear(1,6) and not isNear(4,5),True)
	shuffle()
	dnAssert("a shuffled board is not solved",isSolved(),False)
	dnAssert("the moves start again",nMoves,0)
