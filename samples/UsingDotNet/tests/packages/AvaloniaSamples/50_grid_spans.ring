# A grid with rows and columns of different sizes (fixed, auto and star) and children that span several cells

load "avalonia.ring"
avUse()

oWindow = avWindow("Grid spans",480,340)
oGrid = new Grid()
oGrid.ColumnDefinitions = (new ColumnDefinitions).Parse("100,Auto,*")
oGrid.RowDefinitions = (new RowDefinitions).Parse("50,*,2*")
oWindow.Content = oGrid

oHeader = cell("Header (3 columns)","#2E86AB")
oGrid.SetColumnSpan(oHeader,3)
oSide = cell("Side (2 rows)","#F18F01")
oGrid.SetRow(oSide,1)
oGrid.SetRowSpan(oSide,2)
oAuto = cell("Auto column","#2A9D8F")
oAuto.Width = 90
oGrid.SetRow(oAuto,1)
oGrid.SetColumn(oAuto,1)
oFill = cell("Star cell","#8E44AD")
oGrid.SetRow(oFill,1)
oGrid.SetColumn(oFill,2)
oBottom = cell("Bottom (2 columns)","#C73E1D")
oGrid.SetRow(oBottom,2)
oGrid.SetColumn(oBottom,1)
oGrid.SetColumnSpan(oBottom,2)
oGrid {
	Children.Add(oHeader)
	Children.Add(oSide)
	Children.Add(oAuto)
	Children.Add(oFill)
	Children.Add(oBottom)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func cell cText, cColor

	oBorder = new Border()
	oBorder.Background = avBrush(cColor)
	oBorder.Margin = avThickness(2)
	oLabel = avText(cText)
	oLabel.Foreground = avBrush("White")
	oLabel.HorizontalAlignment = "Center"
	oLabel.VerticalAlignment = "Center"
	oBorder.Child = oLabel
	return oBorder
