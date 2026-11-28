# Towers of Hanoi: move the disks from the left peg to the right peg, a bigger disk never on a smaller one; Solve shows the shortest way

load "../../avalonia.ring"
avUse()

aPegs = [[],[],[]]          # the disks of each peg, the bottom first (a bigger number is a bigger disk)
nDisks = 4
nMoves = 0
nSelected = 0          # the peg that a disk was picked from (0 when none)
aSolution = []
aColors = ["#E63946","#F4A261","#E9C46A","#2A9D8F","#264653","#8E44AD","#34495E"]

oWindow = avWindow("Towers of Hanoi",480,380)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oInfo = avText("")
oInfo.FontSize = 16
oCanvas = new Canvas()
oCanvas {
	Width = 440
	Height = 210
	Background = avBrush("#F4F1DE")
}
oCount = new NumericUpDown()
oCount {
	Minimum = 1
	Maximum = 7
	Value = 4
	Width = 80
}
oBar = avRow(6)
oBar {
	Children.Add(avButton("Peg 1","pick(1)"))
	Children.Add(avButton("Peg 2","pick(2)"))
	Children.Add(avButton("Peg 3","pick(3)"))
	Children.Add(avText("Disks"))
	Children.Add(oCount)
	Children.Add(avButton("New","newGame()"))
	Children.Add(avButton("Solve","solveGame()"))
}
oPanel {
	Children.Add(oInfo)
	Children.Add(oCanvas)
	Children.Add(oBar)
}
newGame()

avRun(oWindow)

# --------------------------------------------------------------------------

func newGame

	nDisks = floor(oCount.Value)
	aPegs = [[],[],[]]
	for nDisk = nDisks to 1 step -1
		aPegs[1] + nDisk
	next
	nMoves = 0
	nSelected = 0
	showAll()

# a peg is clicked: the first click picks the top disk, the second one drops it
func pick nPeg

	if nSelected = 0
		if len(aPegs[nPeg]) > 0
			nSelected = nPeg
		ok
	else
		moveDisk(nSelected,nPeg)
		nSelected = 0
	ok
	showAll()

# a disk goes from a peg to another when it is not put on a smaller disk
func moveDisk nFrom, nTo

	if nFrom = nTo or len(aPegs[nFrom]) = 0
		return False
	ok
	nDisk = aPegs[nFrom][len(aPegs[nFrom])]
	if len(aPegs[nTo]) > 0 and aPegs[nTo][len(aPegs[nTo])] < nDisk
		return False
	ok
	del(aPegs[nFrom],len(aPegs[nFrom]))
	aPegs[nTo] + nDisk
	nMoves++
	return True

# the moves that solve a tower of n disks: [from, to] pairs
func hanoi nCount, nFrom, nTo, nVia

	if nCount = 0
		return []
	ok
	aMoves = hanoi(nCount - 1,nFrom,nVia,nTo)
	aMoves + [nFrom,nTo]
	aMore = hanoi(nCount - 1,nVia,nTo,nFrom)
	for aMove in aMore
		aMoves + aMove
	next
	return aMoves

# the solution is played from the start
func solveGame

	newGame()
	aSolution = hanoi(nDisks,1,3,2)
	for aMove in aSolution
		moveDisk(aMove[1],aMove[2])
	next
	showAll()

func isWon

	return len(aPegs[3]) = nDisks

func showAll

	oCanvas.Children.Clear()
	for nPeg = 1 to 3
		nCenter = 70 + (nPeg - 1) * 150
		oRod = new Rectangle()
		oRod.Width = 6
		oRod.Height = 170
		oRod.Fill = avBrush("#555555")
		oCanvas.SetLeft(oRod,nCenter - 3)
		oCanvas.SetTop(oRod,30)
		oCanvas.Children.Add(oRod)
		nLevel = 0
		for nDisk in aPegs[nPeg]
			oDisk = new Rectangle()
			oDisk.Width = 20 + nDisk * 14
			oDisk.Height = 18
			oDisk.Fill = avBrush(aColors[nDisk])
			oCanvas.SetLeft(oDisk,nCenter - oDisk.Width / 2)
			oCanvas.SetTop(oDisk,182 - nLevel * 20)
			oCanvas.Children.Add(oDisk)
			nLevel++
		next
	next
	if isWon()
		oInfo.Text = "Solved in " + nMoves + " moves (the best is " + (pow(2,nDisks) - 1) + ")"
	but nSelected > 0
		oInfo.Text = "Moves: " + nMoves + "   Disk picked from peg " + nSelected
	else
		oInfo.Text = "Moves: " + nMoves
	ok
