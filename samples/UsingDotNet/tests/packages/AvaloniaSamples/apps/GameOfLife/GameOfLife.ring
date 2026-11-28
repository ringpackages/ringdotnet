# The game of life: cells live or die by the number of living neighbors; click a cell to change it, press Run to watch the generations

load "../../avalonia.ring"
avUse()

nSize = 24
nCell = 16
aCells = list(nSize * nSize)          # 1 = alive
aShapes = []
nGeneration = 0

oWindow = avWindow("Game of life",nSize * nCell + 40,nSize * nCell + 130)
oPanel = avStack(6,10)
oWindow.Content = oPanel
oCanvas = new Canvas()
oCanvas {
	Width = nSize * nCell
	Height = nSize * nCell
	Background = avBrush("#222222")
	setPointerPressedEvent("pressed(aDotNetArgs[2].GetPosition(oCanvas))")
}
for nIndex = 1 to nSize * nSize
	aCells[nIndex] = 0
	oShape = new Rectangle()
	oShape.Width = nCell - 1
	oShape.Height = nCell - 1
	oShape.Fill = avBrush("#222222")
	oCanvas.SetLeft(oShape,((nIndex - 1) % nSize) * nCell)
	oCanvas.SetTop(oShape,floor((nIndex - 1) / nSize) * nCell)
	oCanvas.Children.Add(oShape)
	aShapes + oShape
next
oInfo = avText("Generation 0, 0 cells")
oRun = avButton("Run","toggleRun()")
oBar = avRow(6)
oBar {
	Children.Add(oRun)
	Children.Add(avButton("Step","nextGeneration()"))
	Children.Add(avButton("Glider","glider()"))
	Children.Add(avButton("Clear","clear()"))
}
oPanel {
	Children.Add(oCanvas)
	Children.Add(oBar)
	Children.Add(oInfo)
}
oTimer = new DispatcherTimer()
oTimer.Interval = dnStatic("System.TimeSpan","FromMilliseconds",[150])
oTimer.setTickEvent("nextGeneration()")
glider()

avRun(oWindow)

# --------------------------------------------------------------------------

# the position of a click is a cell
func pressed oPosition

	nColumn = floor(oPosition.X / nCell)
	nRow = floor(oPosition.Y / nCell)
	if nColumn >= 0 and nColumn < nSize and nRow >= 0 and nRow < nSize
		toggle(nRow * nSize + nColumn + 1)
	ok

func toggle nIndex

	aCells[nIndex] = 1 - aCells[nIndex]
	paint(nIndex)
	count()

# a cell is drawn white when it is alive
func paint nIndex

	if aCells[nIndex] = 1
		aShapes[nIndex].Fill = avBrush("#F4F1DE")
	else
		aShapes[nIndex].Fill = avBrush("#222222")
	ok

func count

	nAlive = 0
	for nValue in aCells
		nAlive += nValue
	next
	oInfo.Text = "Generation " + nGeneration + ", " + nAlive + " cells"
	return nAlive

# the living neighbors of a cell (the world has no edge: the left side is next to the right side)
func neighbors nIndex

	nColumn = (nIndex - 1) % nSize
	nRow = floor((nIndex - 1) / nSize)
	nTotal = 0
	for nDy = -1 to 1
		for nDx = -1 to 1
			if not (nDx = 0 and nDy = 0)
				nOtherColumn = (nColumn + nDx + nSize) % nSize
				nOtherRow = (nRow + nDy + nSize) % nSize
				nTotal += aCells[nOtherRow * nSize + nOtherColumn + 1]
			ok
		next
	next
	return nTotal

# the next generation
func nextGeneration

	aNext = list(nSize * nSize)
	for nIndex = 1 to nSize * nSize
		nNear = neighbors(nIndex)
		if aCells[nIndex] = 1
			aNext[nIndex] = (nNear = 2 or nNear = 3)
		else
			aNext[nIndex] = (nNear = 3)
		ok
	next
	for nIndex = 1 to nSize * nSize
		if aNext[nIndex] != aCells[nIndex]
			aCells[nIndex] = aNext[nIndex]
			paint(nIndex)
		ok
	next
	nGeneration++
	count()

func clear

	for nIndex = 1 to nSize * nSize
		if aCells[nIndex] = 1
			aCells[nIndex] = 0
			paint(nIndex)
		ok
	next
	nGeneration = 0
	count()

func glider

	clear()
	for aPoint in [[2,1],[3,2],[1,3],[2,3],[3,3]]
		toggle((aPoint[2] - 1) * nSize + aPoint[1])
	next

func toggleRun

	if oTimer.IsEnabled
		oTimer.Stop()
		oRun.Content = "Run"
	else
		oTimer.Start()
		oRun.Content = "Stop"
	ok
