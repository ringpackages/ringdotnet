# the checks of EightQueens.ring: run with  ring EightQueens.ring --selftest

func selfTest

	dnAssert("there are 92 solutions",len(aSolutions),92)
	dnAssert("the text",oInfo.Text,"Solution 1 of 92")
	# the first solution: 1 5 8 6 3 7 2 4
	dnAssert("the first queen",aSolutions[1][1],1)
	dnAssert("the second queen",aSolutions[1][2],5)
	nQueens = 0
	for nSquare = 1 to 64
		if aSquares[nSquare].Child.Text = "Q"
			nQueens++
		ok
	next
	dnAssert("eight queens on the board",nQueens,8)
	dnAssert("the queen of the first row is in the first column",aSquares[1].Child.Text,"Q")
	# every solution is valid: no two queens share a column or a diagonal
	nBad = 0
	for aOne in aSolutions
		for nA = 1 to 8
			for nB = nA + 1 to 8
				if aOne[nA] = aOne[nB] or fabs(aOne[nA] - aOne[nB]) = nB - nA
					nBad++
				ok
			next
		next
	next
	dnAssert("no solution has queens that attack each other",nBad,0)
	nextSolution()
	dnAssert("the next solution",oInfo.Text,"Solution 2 of 92")
	previousSolution()
	previousSolution()
	dnAssert("before the first comes the last",oInfo.Text,"Solution 92 of 92")
	dnAssert("a column that is not safe",isSafe([1],1) or isSafe([1],2),False)
	dnAssert("a column that is safe",isSafe([1],3),True)
