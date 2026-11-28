# A uniform grid: cells of the same size; a button grid whose size changes with a slider

load "avalonia.ring"
avUse()

oWindow = avWindow("Uniform grid",420,380)
oDock = new DockPanel()
oWindow.Content = oDock
oSlider = new Slider()
oSlider {
	Minimum = 1
	Maximum = 6
	Value = 3
	TickFrequency = 1
	IsSnapToTickEnabled = True
	Margin = avThickness(8)
	setValueChangedEvent("resize()")
}
oDock.SetDock(oSlider,"Bottom")
oGrid = new UniformGrid()
oDock {
	Children.Add(oSlider)
	Children.Add(oGrid)
}
resize()

avRun(oWindow)

# --------------------------------------------------------------------------

# the grid has n columns and n rows of buttons
func resize

	nSize = floor(oSlider.Value)
	oGrid.Columns = nSize
	oGrid.Rows = nSize
	oGrid.Children.Clear()
	for nCell = 1 to nSize * nSize
		oButton = avButton("" + nCell,"")
		oButton.HorizontalAlignment = "Stretch"
		oButton.VerticalAlignment = "Stretch"
		oButton.HorizontalContentAlignment = "Center"
		oButton.VerticalContentAlignment = "Center"
		oButton.Margin = avThickness(2)
		oGrid.Children.Add(oButton)
	next
