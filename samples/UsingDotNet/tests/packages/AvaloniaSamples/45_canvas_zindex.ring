# Overlapping shapes on a canvas: the Z index tells which one is in front; a click brings a shape to the front

load "avalonia.ring"
avUse()

oWindow = avWindow("Z order",380,300)
oCanvas = new Canvas()
oWindow.Content = oCanvas
aShapes = []
aColors = ["#E63946","#2A9D8F","#264653"]
nTop = 3
for nShape = 1 to 3
	oBox = new Rectangle()
	oBox {
		Width = 140
		Height = 100
		Fill = avBrush(aColors[nShape])
		setPointerPressedEvent("front(" + nShape + ")")
	}
	oCanvas.SetLeft(oBox,30 + (nShape - 1) * 60)
	oCanvas.SetTop(oBox,30 + (nShape - 1) * 40)
	oBox.ZIndex = nShape
	oCanvas.Children.Add(oBox)
	aShapes + oBox
next

avRun(oWindow)

# --------------------------------------------------------------------------

# a shape comes in front of the others
func front nShape

	nTop++
	aShapes[nShape].ZIndex = nTop
