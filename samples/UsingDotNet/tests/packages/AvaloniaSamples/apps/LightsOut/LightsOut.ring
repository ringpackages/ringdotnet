# Lights out: a press toggles the cell and its four neighbors; turn all the lights off

load "../../avalonia.ring"
avUse()

nSize = 5
aLights = list(nSize * nSize)          # 1 = on
aButtons = []
nMoves = 0

oWindow = avWindow("Lights out",340,430)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oInfo = avText("")
oInfo.FontSize = 18
oInfo.HorizontalAlignment = "Center"
oGrid = new UniformGrid()
oGrid.Columns = nSize
oGrid.Rows = nSize
oGrid.Height = 290
for nCell = 1 to nSize * nSize
	oButton = avButton("","press(" + nCell + ")")
	oButton {
		HorizontalAlignment = "Stretch"
		VerticalAlignment = "Stretch"
		Margin = avThickness(3)
	}
	aButtons + oButton
	oGrid.Children.Add(oButton)
next
oPanel {
	Children.Add(oInfo)
	Children.Add(oGrid)
	Children.Add(avButton("New game","newGame()"))
}
newGame()

avRun(oWindow)

# --------------------------------------------------------------------------

# a game is made by pressing cells at random from the solved board, so it can always be solved
func newGame

	for nCell = 1 to nSize * nSize
		aLights[nCell] = 0
	next
	nMoves = 0
	while lightsOn() < 5
		toggleAround(random(nSize * nSize - 1) + 1)
		toggleAround(random(nSize * nSize - 1) + 1)
		toggleAround(random(nSize * nSize - 1) + 1)
	end
	showAll()

# a cell and its neighbors change
func toggleAround nCell

	nColumn = (nCell - 1) % nSize
	nRow = floor((nCell - 1) / nSize)
	for aOffset in [[0,0],[1,0],[-1,0],[0,1],[0,-1]]
		nC = nColumn + aOffset[1]
		nR = nRow + aOffset[2]
		if nC >= 0 and nC < nSize and nR >= 0 and nR < nSize
			nIndex = nR * nSize + nC + 1
			aLights[nIndex] = 1 - aLights[nIndex]
		ok
	next

func lightsOn

	nOn = 0
	for nValue in aLights
		nOn += nValue
	next
	return nOn

func press nCell

	if lightsOn() = 0
		return
	ok
	toggleAround(nCell)
	nMoves++
	showAll()

func showAll

	for nCell = 1 to nSize * nSize
		if aLights[nCell] = 1
			aButtons[nCell].Background = avBrush("#F4D35E")
		else
			aButtons[nCell].Background = avBrush("#2B2D42")
		ok
	next
	if lightsOn() = 0
		oInfo.Text = "Solved in " + nMoves + " moves!"
	else
		oInfo.Text = "Moves: " + nMoves + "   Lights on: " + lightsOn()
	ok
