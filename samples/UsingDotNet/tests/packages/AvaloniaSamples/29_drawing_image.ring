# A picture made of drawings (DrawingImage): geometries with brushes and pens, shown by an Image control

load "avalonia.ring"
avUse()

oWindow = avWindow("Drawing",340,340)
oGroup = new DrawingGroup()
oSky = drawing("RectangleGeometry","0,0,200,200","#87CEEB","")
oSun = new GeometryDrawing()
oSun.Brush = avBrush("#FFD93D")
oSun.Geometry = (new EllipseGeometry).@New([ :rect = (new Rect).Parse("130,20,40,40") ])
oGrass = drawing("RectangleGeometry","0,140,200,60","#4CAF50","")
oHouse = drawing("RectangleGeometry","40,90,70,60","#E07A5F","#3D405B")
oRoof = new GeometryDrawing()
oRoof.Brush = avBrush("#3D405B")
oRoof.Geometry = (new Geometry).Parse("M 30,90 L 75,50 L 120,90 Z")
oGroup {
	Children.Add(oSky)
	Children.Add(oSun)
	Children.Add(oGrass)
	Children.Add(oHouse)
	Children.Add(oRoof)
}
oPicture = new DrawingImage()
oPicture.Drawing = oGroup
oImage = new Image()
oImage {
	Source = oPicture
	Stretch = "Uniform"
	Margin = avThickness(16)
}
oWindow.Content = oImage

avRun(oWindow)

# --------------------------------------------------------------------------

# a rectangle drawing: the rectangle as text "x,y,width,height", the fill and the color of the line ("" for no line)
func drawing cKind, cRect, cFill, cLine

	oDrawing = new GeometryDrawing()
	oDrawing.Brush = avBrush(cFill)
	oRectangle = (new RectangleGeometry).@New([ :rect = (new Rect).Parse(cRect) ])
	oDrawing.Geometry = oRectangle
	if cLine != ""
		oPen = new Pen()
		oPen.Brush = avBrush(cLine)
		oPen.Thickness = 2
		oDrawing.Pen = oPen
	ok
	return oDrawing
