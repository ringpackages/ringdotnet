# the checks of 07_shapes.ring: run with  ring 07_shapes.ring --selftest

func selfTest

	oCanvas.Measure((new Size).@New([ :width = 420, :height = 300 ]))
	oCanvas.Arrange((new Rect).Parse("0,0,420,300"))
	dnAssert("five shapes",oCanvas.Children.Count,5)
	dnAssert("the rectangle is where the canvas put it: left",oBox.Bounds.X,20)
	dnAssert("the rectangle is where the canvas put it: top",oBox.Bounds.Y,20)
	dnAssert("the size of the rectangle",oBox.Bounds.Width,120)
	dnAssert("the stroke thickness",oBox.StrokeThickness,3)
	dnAssert("the ellipse",oCircle.Bounds.Width,80)
	dnAssert("the color of the fill",oBox.Fill.Color.B,171)
	dnAssert("the polygon has three points",oTriangle.Points.Count,3)
	dnAssert("the path has geometry",oArrow.Data.Bounds.Width,100)
	dnAssert("the line goes from x 20 to x 260",oLine.EndPoint.X - oLine.StartPoint.X,240)
