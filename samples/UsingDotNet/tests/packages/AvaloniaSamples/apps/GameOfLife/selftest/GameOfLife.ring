# the checks of GameOfLife.ring: run with  ring GameOfLife.ring --selftest

func selfTest

	dnAssert("the glider has five cells",count(),5)
	dnAssert("the cells are shapes on the canvas",oCanvas.Children.Count,nSize * nSize)
	# a glider keeps its five cells and moves one cell down and to the right in four generations
	for nStep = 1 to 4
		nextGeneration()
	next
	dnAssert("the glider still has five cells",count(),5)
	dnAssert("the generation",nGeneration,4)
	dnAssert("the cell that the glider reached",aCells[(3 - 1) * nSize + 3 + 1] + aCells[(4 - 1) * nSize + 2 + 1],2)
	# a blinker changes between a row and a column
	clear()
	for nColumn = 5 to 7
		toggle(10 * nSize + nColumn)
	next
	dnAssert("a row of three",aCells[10 * nSize + 6],1)
	nextGeneration()
	dnAssert("the row became a column",aCells[9 * nSize + 6] + aCells[10 * nSize + 6] + aCells[11 * nSize + 6],3)
	dnAssert("the sides of the row died",aCells[10 * nSize + 5] + aCells[10 * nSize + 7],0)
	nextGeneration()
	dnAssert("the blinker is a row again",aCells[10 * nSize + 5] + aCells[10 * nSize + 6] + aCells[10 * nSize + 7],3)
	# a click on the canvas changes a cell
	clear()
	pressed((new Point).@New([ :x = 3 * nCell + 5, :y = 2 * nCell + 5 ]))
	dnAssert("a click made a cell alive",aCells[2 * nSize + 3 + 1],1)
	pressed((new Point).@New([ :x = 3 * nCell + 5, :y = 2 * nCell + 5 ]))
	dnAssert("a second click made it die",count(),0)
	# a block does not change
	for nIndex in [5 * nSize + 5,5 * nSize + 6,6 * nSize + 5,6 * nSize + 6]
		toggle(nIndex)
	next
	nextGeneration()
	dnAssert("a block is stable",count(),4)
	# the world has no edge
	clear()
	toggle(1)
	dnAssert("a corner cell is next to the other corners",neighbors(nSize * nSize),1)
