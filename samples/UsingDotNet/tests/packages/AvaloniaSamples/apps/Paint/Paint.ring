# Paint: draw with the pointer on a canvas; a color, a brush size, undo and clear

load "../../avalonia.ring"
avUse()

aColors = ["#000000","#E63946","#2A9D8F","#264653","#F4A261","#8E44AD"]
cColor = "#000000"
nBrush = 6
aStrokes = []          # the shapes of each stroke
lDown = False
oLast = ""

oWindow = avWindow("Paint",520,440)
oDock = new DockPanel()
oWindow.Content = oDock
oBar = avRow(6)
oBar.Margin = avThickness(6)
oDock.SetDock(oBar,"Top")
for nColor = 1 to len(aColors)
	oSwatch = avButton("","pick(" + nColor + ")")
	oSwatch {
		Width = 28
		Height = 28
		Background = avBrush(aColors[nColor])
	}
	oBar.Children.Add(oSwatch)
next
oSize = new Slider()
oSize {
	Minimum = 1
	Maximum = 30
	Value = 6
	Width = 120
	setValueChangedEvent("sizeChanged()")
}
oBar {
	Children.Add(oSize)
	Children.Add(avButton("Undo","undo()"))
	Children.Add(avButton("Clear","clear()"))
}
oCanvas = new Canvas()
oCanvas {
	Background = avBrush("White")
	setPointerPressedEvent("pressed(aDotNetArgs[2].GetPosition(oCanvas))")
	setPointerMovedEvent("moved(aDotNetArgs[2].GetPosition(oCanvas))")
	setPointerReleasedEvent("released()")
}
oDock.Children.Add(oBar)
oDock.Children.Add(oCanvas)

avRun(oWindow)

# --------------------------------------------------------------------------

func pick nColor

	cColor = aColors[nColor]

func sizeChanged

	nBrush = floor(oSize.Value)

# a dot of the brush at a position
func dot oPosition

	oDot = new Ellipse()
	oDot.Width = nBrush
	oDot.Height = nBrush
	oDot.Fill = avBrush(cColor)
	oCanvas.SetLeft(oDot,oPosition.X - nBrush / 2)
	oCanvas.SetTop(oDot,oPosition.Y - nBrush / 2)
	oCanvas.Children.Add(oDot)
	aStrokes[len(aStrokes)][2] += 1

func pressed oPosition

	lDown = True
	aStrokes + [cColor,0]
	dot(oPosition)

func moved oPosition

	if lDown
		dot(oPosition)
	ok

func released

	lDown = False

# the last stroke is removed: its dots are the last children of the canvas
func undo

	if len(aStrokes) = 0
		return
	ok
	nDots = aStrokes[len(aStrokes)][2]
	for nDot = 1 to nDots
		oCanvas.Children.RemoveAt(oCanvas.Children.Count - 1)
	next
	del(aStrokes,len(aStrokes))

func clear

	oCanvas.Children.Clear()
	aStrokes = []
