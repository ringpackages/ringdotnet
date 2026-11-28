# the checks of Minesweeper.ring: run with  ring Minesweeper.ring --selftest

func selfTest

	dnAssert("the start text",oInfo.Text,"Mines left: 10")
	dnAssert("81 cells",len(aButtons),81)
	click(41)
	nMines = 0
	for nValue in aMine
		nMines += nValue
	next
	dnAssert("ten mines were placed",nMines,10)
	dnAssert("the first cell is never a mine",aMine[41],0)
	dnAssert("the first cell is open",aOpen[41],1)
	# the neighbors of a corner and of a middle cell
	dnAssert("a corner has three neighbors",len(around(1)),3)
	dnAssert("a middle cell has eight neighbors",len(around(41)),8)
	# a board that is set by hand: one mine in the corner
	newGame()
	lFirst = False
	aMine[1] = 1
	nMines = 1
	click(81)
	dnAssert("the cells next to the mine open too and show their number",aOpen[2] + aOpen[10] + aOpen[11],3)
	dnAssert("the far cells opened",aOpen[80],1)
	dnAssert("the cell next to the mine shows a 1",aButtons[2].Content,"1")
	dnAssert("the cell of the mine is still closed",aOpen[1],0)
	nMines = 10
	# flags
	newGame()
	oFlag.IsChecked = True
	click(5)
	dnAssert("a flag",aButtons[5].Content,"F")
	dnAssert("the mines left",oInfo.Text,"Mines left: 9")
	click(5)
	dnAssert("the flag is removed",aButtons[5].Content,"")
	oFlag.IsChecked = False
	# a mine ends the game
	newGame()
	lFirst = False
	aMine[3] = 1
	click(3)
	dnAssert("the game is over",lOver,True)
	dnAssert("the text",oInfo.Text,"Boom! Game over")
	click(4)
	dnAssert("no click after the end",aOpen[4],0)
	# a win: every cell without a mine is open
	newGame()
	lFirst = False
	aMine[3] = 1
	for nCell = 1 to 81
		if nCell != 3
			aOpen[nCell] = 1
		ok
	next
	showAll()
	dnAssert("a win",oInfo.Text,"You cleared the field!")
