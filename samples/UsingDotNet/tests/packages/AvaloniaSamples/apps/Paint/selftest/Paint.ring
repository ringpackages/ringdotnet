# the checks of Paint.ring: run with  ring Paint.ring --selftest
# (the pointer events call the functions pressed(), moved() and released() with positions; the checks call them the same way)

func selfTest

	dnAssert("an empty canvas",oCanvas.Children.Count,0)
	pressed(point(10,10))
	moved(point(20,20))
	moved(point(30,30))
	released()
	dnAssert("a stroke of three dots",oCanvas.Children.Count,3)
	moved(point(40,40))
	dnAssert("the pointer does nothing when it is not down",oCanvas.Children.Count,3)
	pick(2)
	oSize.Value = 12
	dnAssert("a new brush size",nBrush,12)
	pressed(point(100,100))
	released()
	dnAssert("a second stroke",oCanvas.Children.Count,4)
	oLastDot = oCanvas.Children.toList()[4]
	dnAssert("the color of the stroke",oLastDot.Fill.Color.R,230)
	dnAssert("the size of the dot",oLastDot.Width,12)
	undo()
	dnAssert("undo removes the last stroke",oCanvas.Children.Count,3)
	undo()
	dnAssert("undo removes the first stroke",oCanvas.Children.Count,0)
	undo()
	dnAssert("undo with nothing to undo",oCanvas.Children.Count,0)
	pressed(point(1,1))
	released()
	clear()
	dnAssert("clear",oCanvas.Children.Count,0)
	dnAssert("no strokes left",len(aStrokes),0)

func point nX, nY

	return (new Point).@New([ :x = nX, :y = nY ])
