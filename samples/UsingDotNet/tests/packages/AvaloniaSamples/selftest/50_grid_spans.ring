# the checks of 50_grid_spans.ring: run with  ring 50_grid_spans.ring --selftest

func selfTest

	oGrid.Measure((new Size).@New([ :width = 480, :height = 300 ]))
	oGrid.Arrange((new Rect).Parse("0,0,480,300"))
	dnAssert("the header spans all the columns",near(oHeader.Bounds.Width,476),True)
	dnAssert("the header is in the first row",near(oHeader.Bounds.Height,46),True)
	dnAssert("the side is in the first column",near(oSide.Bounds.Width,96),True)
	dnAssert("the side spans two rows",near(oSide.Bounds.Height,246),True)
	dnAssert("the auto column is as wide as its cell",near(oAuto.Bounds.Width,90),True)
	dnAssert("the star cell takes the rest of the width",oFill.Bounds.X > oAuto.Bounds.X,True)
	dnAssert("the star cell right side is the edge of the grid",floor(oFill.Bounds.Right + 2),480)
	dnAssert("the last row is twice as high as the middle row",fabs(oBottom.Bounds.Height - 2 * oFill.Bounds.Height) <= 8,True)
	dnAssert("the bottom spans two columns",oBottom.Bounds.Width > oFill.Bounds.Width,True)
	dnAssert("the span of the header",oGrid.GetColumnSpan(oHeader),3)
	dnAssert("the row of the bottom",oGrid.GetRow(oBottom),2)

# two numbers that are the same up to the rounding of the layout
func near nA, nB

	return fabs(nA - nB) < 3
