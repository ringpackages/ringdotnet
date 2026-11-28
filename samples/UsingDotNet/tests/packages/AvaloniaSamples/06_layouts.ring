# Layouts: a Grid with sized columns and rows, a DockPanel, a WrapPanel and a StackPanel

load "avalonia.ring"
avUse()

oWindow = avWindow("Layouts",520,360)
oGrid = new Grid()
oGrid.ColumnDefinitions = (new ColumnDefinitions).Parse("120,*,2*")
oGrid.RowDefinitions = (new RowDefinitions).Parse("60,*")
oWindow.Content = oGrid

# the cell that is 120 wide and 60 high: a title
oTitle = box("Title","#2E86AB")
oGrid.SetColumn(oTitle,0)
oGrid.SetRow(oTitle,0)

# a dock panel: a header on top, a footer at the bottom, the rest in the middle
oDock = new DockPanel()
oHeader = box("Top","#F18F01")
oFooter = box("Bottom","#C73E1D")
oMiddle = box("Fill","#3B1F2B")
oHeader.Height = 40
oFooter.Height = 40
oDock.SetDock(oHeader,"Top")
oDock.SetDock(oFooter,"Bottom")
oDock {
	Children.Add(oHeader)
	Children.Add(oFooter)
	Children.Add(oMiddle)
}
oGrid.SetColumn(oDock,1)
oGrid.SetRow(oDock,0)
oGrid.SetRowSpan(oDock,2)

# a wrap panel: boxes that go to the next line when the line is full
oWrap = new WrapPanel()
for nBox = 1 to 12
	oSmall = box("" + nBox,"#6A4C93")
	oSmall.Width = 60
	oSmall.Height = 40
	oSmall.Margin = avThickness(3)
	oWrap.Children.Add(oSmall)
next
oGrid.SetColumn(oWrap,2)
oGrid.SetRow(oWrap,0)
oGrid.SetRowSpan(oWrap,2)

# a stack panel in the first column, below the title
oStack = new StackPanel()
oStack.Spacing = 4
for cName in ["One","Two","Three"]
	oStack.Children.Add(box(cName,"#1B998B"))
next
oGrid.SetColumn(oStack,0)
oGrid.SetRow(oStack,1)
oGrid.Children.Add(oTitle)
oGrid.Children.Add(oDock)
oGrid.Children.Add(oWrap)
oGrid.Children.Add(oStack)

avRun(oWindow)

# --------------------------------------------------------------------------

# a colored border with a centered text
func box cText, cColor

	oBorder = new Border()
	oBorder.Background = avBrush(cColor)
	oBorder.CornerRadius = (new CornerRadius).Parse("4")
	oLabel = avText(cText)
	oLabel.Foreground = avBrush("White")
	oLabel.HorizontalAlignment = "Center"
	oLabel.VerticalAlignment = "Center"
	oBorder.Child = oLabel
	return oBorder
