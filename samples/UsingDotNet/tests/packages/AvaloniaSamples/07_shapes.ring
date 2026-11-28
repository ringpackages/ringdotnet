# Shapes on a Canvas: a rectangle, an ellipse, a line, a polygon and a path made from path text

load "avalonia.ring"
avUse()

oWindow = avWindow("Shapes",420,300)
oCanvas = new Canvas()
oWindow.Content = oCanvas

oBox = new Rectangle()
oBox {
	Width = 120
	Height = 70
	Fill = avBrush("#2E86AB")
	Stroke = avBrush("#1B4965")
	StrokeThickness = 3
}
oCanvas.SetLeft(oBox,20)
oCanvas.SetTop(oBox,20)

oCircle = new Ellipse()
oCircle {
	Width = 80
	Height = 80
	Fill = avBrush("#F18F01")
}
oCanvas.SetLeft(oCircle,180)
oCanvas.SetTop(oCircle,15)

oLine = new Line()
oLine {
	StartPoint = (new Point).@New([ :x = 20, :y = 130 ])
	EndPoint = (new Point).@New([ :x = 260, :y = 130 ])
	Stroke = avBrush("#C73E1D")
	StrokeThickness = 4
}

oTriangle = new Polygon()
oTriangle {
	Fill = avBrush("#3B1F2B")
}
for cPoint in ["0,60","40,0","80,60"]
	oTriangle.Points.Add((new Point).Parse(cPoint))
next
oCanvas.SetLeft(oTriangle,300)
oCanvas.SetTop(oTriangle,20)

oArrow = new ShapesPath()
oArrow {
	Data = (new Geometry).Parse("M 0,20 L 60,20 L 60,0 L 100,30 L 60,60 L 60,40 L 0,40 Z")
	Fill = avBrush("#1B998B")
}
oCanvas.SetLeft(oArrow,20)
oCanvas.SetTop(oArrow,160)

oCanvas {
	Children.Add(oBox)
	Children.Add(oCircle)
	Children.Add(oLine)
	Children.Add(oTriangle)
	Children.Add(oArrow)
}

avRun(oWindow)
