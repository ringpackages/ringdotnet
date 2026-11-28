# The keyboard: the arrow keys move a square on a canvas, the other keys are shown (the KeyDown event of the window)

load "avalonia.ring"
avUse()

oWindow = avWindow("Keyboard",420,340)
oDock = new DockPanel()
oWindow.Content = oDock
oInfo = avText("Press the arrow keys")
oInfo.Margin = avThickness(6)
oDock.SetDock(oInfo,"Bottom")
oCanvas = new Canvas()
oCanvas.Background = avBrush("#E8F1F2")
oSquare = new Rectangle()
oSquare {
	Width = 40
	Height = 40
	Fill = avBrush("#006494")
}
nX = 190
nY = 120
oCanvas.SetLeft(oSquare,nX)
oCanvas.SetTop(oSquare,nY)
oCanvas.Children.Add(oSquare)
oDock {
	Children.Add(oInfo)
	Children.Add(oCanvas)
}
oWindow.setKeyDownEvent("keyDown(aDotNetArgs[2].Key)")

avRun(oWindow)

# --------------------------------------------------------------------------

# the name of the key: Left, Right, Up, Down, A, Space ...
func keyDown cKey

	switch cKey
	on "Left"
		nX = max(0,nX - 10)
	on "Right"
		nX = min(380,nX + 10)
	on "Up"
		nY = max(0,nY - 10)
	on "Down"
		nY = min(240,nY + 10)
	other
		oInfo.Text = "Key: " + cKey
		return
	off
	oCanvas.SetLeft(oSquare,nX)
	oCanvas.SetTop(oSquare,nY)
	oInfo.Text = "The square is at " + nX + ", " + nY
