# A grid splitter: the bar between two columns; dragging it changes their widths (here a slider does the same)

load "avalonia.ring"
avUse()

oWindow = avWindow("Splitter",480,300)
oGrid = new Grid()
oGrid.ColumnDefinitions = (new ColumnDefinitions).Parse("*,6,*")
oWindow.Content = oGrid
oLeft = pane("Left pane","#CDE7F0")
oRight = pane("Right pane","#F4E1D2")
oBar = new GridSplitter()
oBar {
	Background = avBrush("#888888")
	ResizeDirection = "Columns"
}
oGrid.SetColumn(oLeft,0)
oGrid.SetColumn(oBar,1)
oGrid.SetColumn(oRight,2)
oGrid {
	Children.Add(oLeft)
	Children.Add(oBar)
	Children.Add(oRight)
}
oInfo = avText("")
oLeft.Child.Children.Add(oInfo)
oInfo.Text = "Drag the bar"

avRun(oWindow)

# --------------------------------------------------------------------------

# a colored pane with a stack panel and a title
func pane cTitle, cColor

	oBorder = new Border()
	oBorder.Background = avBrush(cColor)
	oContent = avStack(6,10)
	oContent.Children.Add(avText(cTitle))
	oBorder.Child = oContent
	return oBorder

# the left column gets a share of the width (the columns are 1: the left pane, 2: the bar, 3: the right pane)
func share nPercent

	oColumns = oGrid.ColumnDefinitions.toList()
	oColumns[1].Width = (new GridLength).@New([ :value = nPercent, :type = "Star" ])
	oColumns[3].Width = (new GridLength).@New([ :value = 100 - nPercent, :type = "Star" ])
