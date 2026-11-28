# Drawing with the pointer: a click on the canvas adds a circle, a drag draws a line; the pointer events give the position

load "avalonia.ring"
avUse()

oWindow = avWindow("Pointer drawing",480,360)
oDock = new DockPanel()
oWindow.Content = oDock
oInfo = avText("Click to add a circle")
oInfo.Margin = avThickness(6)
oDock.SetDock(oInfo,"Bottom")
oCanvas = new Canvas()
oCanvas.Background = avBrush("#F4F1DE")
oCanvas {
	setPointerPressedEvent("pressed(aDotNetArgs[2].GetPosition(oCanvas))")
	setPointerMovedEvent("moved(aDotNetArgs[2].GetPosition(oCanvas))")
	setPointerReleasedEvent("released(aDotNetArgs[2].GetPosition(oCanvas))")
}
oDock {
	Children.Add(oInfo)
	Children.Add(oCanvas)
}

aColors = ["#E07A5F","#3D405B","#81B29A","#F2CC8F"]
nCircles = 0
lDown = False
oStart = ""

avRun(oWindow)

# --------------------------------------------------------------------------

# each handler gets the position of the pointer on the canvas (a point)
func pressed oPosition

	lDown = True
	oStart = oPosition

func moved oPosition

	oInfo.Text = "x = " + floor(oPosition.X) + ", y = " + floor(oPosition.Y)

func released oEnd

	if not lDown
		return
	ok
	lDown = False
	if fabs(oEnd.X - oStart.X) < 4 and fabs(oEnd.Y - oStart.Y) < 4
		addCircle(oEnd.X,oEnd.Y)
	else
		addLine(oStart,oEnd)
	ok

func addCircle nX, nY

	nCircles++
	oCircle = new Ellipse()
	oCircle.Width = 30
	oCircle.Height = 30
	oCircle.Fill = avBrush(aColors[(nCircles - 1) % len(aColors) + 1])
	oCanvas.SetLeft(oCircle,nX - 15)
	oCanvas.SetTop(oCircle,nY - 15)
	oCanvas.Children.Add(oCircle)
	oInfo.Text = "" + nCircles + " circles"

func addLine oFrom, oTo

	oLine = new Line()
	oLine.StartPoint = oFrom
	oLine.EndPoint = oTo
	oLine.Stroke = avBrush("#3D405B")
	oLine.StrokeThickness = 3
	oCanvas.Children.Add(oLine)
