# the checks of 17_scrollviewer.ring: run with  ring 17_scrollviewer.ring --selftest

func selfTest

	oWindow.Measure((new Size).@New([ :width = 360, :height = 320 ]))
	oWindow.Arrange((new Rect).Parse("0,0,360,320"))
	dnAssert("the content is higher than the window",oScroll.Extent.Height > oScroll.Viewport.Height,True)
	dnAssert("it starts at the top",oScroll.Offset.Y,0)
	toEnd()
	avPump()
	dnAssert("the end of the content",oScroll.Offset.Y > 0,True)
	dnAssert("the offset is the extent minus the viewport",fabs(oScroll.Offset.Y - (oScroll.Extent.Height - oScroll.Viewport.Height)) < 2,True)
	toTop()
	avPump()
	dnAssert("back to the top",oScroll.Offset.Y,0)
	dnAssert("sixty lines",oLines.Children.Count,60)
