# the checks of 32_grid_splitter.ring: run with  ring 32_grid_splitter.ring --selftest

func selfTest

	oGrid.Measure((new Size).@New([ :width = 480, :height = 300 ]))
	oGrid.Arrange((new Rect).Parse("0,0,480,300"))
	dnAssert("three columns",oGrid.ColumnDefinitions.Count,3)
	dnAssert("equal panes at first",fabs(oLeft.Bounds.Width - oRight.Bounds.Width) < 2,True)
	dnAssert("the bar is 6 wide",fabs(oBar.Bounds.Width - 6) < 1,True)
	share(25)
	oGrid.Measure((new Size).@New([ :width = 480, :height = 300 ]))
	oGrid.Arrange((new Rect).Parse("0,0,480,300"))
	dnAssert("the left pane is a third of the right one",fabs(oLeft.Bounds.Width * 3 - oRight.Bounds.Width) < 4,True)
	dnAssert("the splitter resizes columns",oBar.ResizeDirection,"Columns")
