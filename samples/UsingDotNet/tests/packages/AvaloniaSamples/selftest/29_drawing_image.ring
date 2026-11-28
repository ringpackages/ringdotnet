# the checks of 29_drawing_image.ring: run with  ring 29_drawing_image.ring --selftest

func selfTest

	dnAssert("five drawings",oGroup.Children.Count,5)
	dnAssert("the picture bounds: width",oPicture.Size.Width,200)
	dnAssert("the picture bounds: height",oPicture.Size.Height,200)
	dnAssert("the sky is blue",oSky.Brush.Color.B,235)
	dnAssert("the house has a line",oHouse.Pen.Thickness,2)
	dnAssert("the sun has no line",oSun.Pen.isNull(),True)
	dnAssert("the roof geometry",oRoof.Geometry.Bounds.Width,90)
	dnAssert("the image shows the picture",oImage.Source.Drawing.Children.Count,5)
	dnAssert("the house is inside the picture",oHouse.Geometry.Bounds.Right <= oPicture.Size.Width,True)
