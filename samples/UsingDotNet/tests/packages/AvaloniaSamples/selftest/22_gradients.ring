# the checks of 22_gradients.ring: run with  ring 22_gradients.ring --selftest

func selfTest

	dnAssert("three stops in the linear gradient",oLinear.GradientStops.Count,3)
	dnAssert("three stops in the radial gradient",oRadial.GradientStops.Count,3)
	oMiddle = oLinear.GradientStops.toList()[2]
	dnAssert("the middle offset",oMiddle.Offset,0.5)
	dnAssert("the middle color",oMiddle.Color.R,255)
	dnAssert("the end point is at the bottom right",oLinear.EndPoint.Point.X,1)
	oLinear.GradientStops.RemoveAt(1)
	dnAssert("a stop is removed",oLinear.GradientStops.Count,2)
	dnAssert("the shapes use the brushes",oFirst.Fill.GradientStops.Count,2)
