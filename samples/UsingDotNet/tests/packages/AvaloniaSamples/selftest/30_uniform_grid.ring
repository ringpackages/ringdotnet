# the checks of 30_uniform_grid.ring: run with  ring 30_uniform_grid.ring --selftest

func selfTest

	dnAssert("nine buttons at first",oGrid.Children.Count,9)
	oGrid.Measure((new Size).@New([ :width = 300, :height = 300 ]))
	oGrid.Arrange((new Rect).Parse("0,0,300,300"))
	oCells = oGrid.Children.toList()
	dnAssert("the cells have the same width",oCells[1].Bounds.Width,oCells[9].Bounds.Width)
	dnAssert("three cells in a row",oCells[2].Bounds.X > oCells[1].Bounds.X,True)
	dnAssert("the fourth cell is in the next row",oCells[4].Bounds.Y > oCells[1].Bounds.Y,True)
	oSlider.Value = 5
	dnAssert("twenty five buttons",oGrid.Children.Count,25)
	dnAssert("five columns",oGrid.Columns,5)
	oSlider.Value = 1
	dnAssert("one button",oGrid.Children.Count,1)
