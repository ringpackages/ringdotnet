# the checks of 06_layouts.ring: run with  ring 06_layouts.ring --selftest

func selfTest

	# the window is 520 wide: the columns are 120, 133 and 266 (the star columns share what is left, 1 to 2)
	oGrid.Measure((new Size).@New([ :width = 500, :height = 320 ]))
	oGrid.Arrange((new Rect).Parse("0,0,500,320"))
	dnAssert("three columns",oGrid.ColumnDefinitions.Count,3)
	dnAssert("two rows",oGrid.RowDefinitions.Count,2)
	dnAssert("the first column is 120 wide",oTitle.Bounds.Width,120)
	dnAssert("the first row is 60 high",oTitle.Bounds.Height,60)
	dnAssert("the dock panel starts after the first column",floor(oDock.Bounds.X),120)
	dnAssert("the star columns share the rest",fabs(oWrap.Bounds.Width - 2 * oDock.Bounds.Width) <= 2,True)
	dnAssert("the header is docked on top",oHeader.Bounds.Y,0)
	dnAssert("the footer is docked at the bottom",floor(oFooter.Bounds.Y + oFooter.Bounds.Height),floor(oDock.Bounds.Height))
	dnAssert("the middle fills the rest",floor(oMiddle.Bounds.Height),floor(oDock.Bounds.Height) - 80)
	dnAssert("the wrap panel has twelve boxes",oWrap.Children.Count,12)
	dnAssert("the first two boxes are on the same line",oWrap.Children.toList()[2].Bounds.Y,oWrap.Children.toList()[1].Bounds.Y)
	dnAssert("the last box is on a later line",oWrap.Children.toList()[12].Bounds.Y > oWrap.Children.toList()[1].Bounds.Y,True)
	dnAssert("the stack is in the second row",oStack.Bounds.Y,60)
