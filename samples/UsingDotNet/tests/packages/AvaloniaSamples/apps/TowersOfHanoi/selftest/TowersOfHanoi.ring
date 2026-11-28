# the checks of TowersOfHanoi.ring: run with  ring TowersOfHanoi.ring --selftest

func selfTest

	dnAssert("four disks on the first peg",len(aPegs[1]),4)
	dnAssert("the biggest disk is at the bottom",aPegs[1][1],4)
	pick(1)
	pick(2)
	dnAssert("the top disk moved",len(aPegs[2]),1)
	dnAssert("it is the smallest disk",aPegs[2][1],1)
	dnAssert("a move is counted",nMoves,1)
	pick(1)
	pick(2)
	dnAssert("a bigger disk cannot go on a smaller one",len(aPegs[2]),1)
	dnAssert("and the move is not counted",nMoves,1)
	pick(1)
	pick(3)
	dnAssert("a disk goes to an empty peg",aPegs[3][1],2)
	dnAssert("an empty peg cannot give a disk",moveDisk(1,1),False)
	# the number of moves of the shortest solution is 2 to the power of n minus 1
	for nCount = 1 to 8
		dnAssert("the solution of " + nCount + " disks",len(hanoi(nCount,1,3,2)),pow(2,nCount) - 1)
	next
	solveGame()
	dnAssert("the game is solved",isWon(),True)
	dnAssert("in the least number of moves",nMoves,15)
	dnAssert("the text",oInfo.Text,"Solved in 15 moves (the best is 15)")
	oCount.Value = 3
	newGame()
	dnAssert("a game of three disks",len(aPegs[1]),3)
	dnAssert("the board shows the disks and the three pegs",oCanvas.Children.Count,6)
