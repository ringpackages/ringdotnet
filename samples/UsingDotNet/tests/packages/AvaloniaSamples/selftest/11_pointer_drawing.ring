# the checks of 11_pointer_drawing.ring: run with  ring 11_pointer_drawing.ring --selftest
# (the events are not sent by the mouse: the functions that the events call are called with positions)

func selfTest

	dnAssert("nothing is drawn at first",oCanvas.Children.Count,0)
	click(100,80)
	click(200,120)
	dnAssert("two clicks add two circles",nCircles,2)
	dnAssert("two circles are on the canvas",oCanvas.Children.Count,2)
	dnAssert("the status",oInfo.Text,"2 circles")
	dnAssert("the first circle is centered on the click",oCanvas.GetLeft(oCanvas.Children.toList()[1]),85)
	dnAssert("the colors go round",oCanvas.Children.toList()[2].Fill.Color.R,61)
	# a drag draws a line
	pressed(point(10,10))
	moved(point(50,60))
	dnAssert("the pointer position is shown",oInfo.Text,"x = 50, y = 60")
	released(point(150,160))
	dnAssert("a drag adds a line",oCanvas.Children.Count,3)
	dnAssert("the line starts where the drag started",oCanvas.Children.toList()[3].StartPoint.X,10)
	dnAssert("the line ends where the drag ended",oCanvas.Children.toList()[3].EndPoint.Y,160)
	dnAssert("a line is not a circle",nCircles,2)

func point nX, nY

	return (new Point).@New([ :x = nX, :y = nY ])

func click nX, nY

	pressed(point(nX,nY))
	released(point(nX,nY))
