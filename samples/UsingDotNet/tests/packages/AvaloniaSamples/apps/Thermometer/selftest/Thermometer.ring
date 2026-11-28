# the checks of Thermometer.ring: run with  ring Thermometer.ring --selftest

func selfTest

	dnAssert("the start state",oState.Text,"Comfortable")
	dnAssert("the start degrees",oDegrees.Text,"20 C")
	dnAssert("the start fahrenheit",oFahrenheit.Text,"68 F")
	oSlider.Value = -20
	dnAssert("the lowest temperature has an empty tube",oFill.Height,0)
	dnAssert("it is cold",oState.Text,"Cold")
	dnAssert("the color is blue",oFill.Fill.Color.B,171)
	oSlider.Value = 50
	dnAssert("the highest temperature has a full tube",oFill.Height,200)
	dnAssert("it is hot",oState.Text,"Hot")
	dnAssert("the color is red",oFill.Fill.Color.R,199)
	oSlider.Value = 0
	dnAssert("the fill is on the bottom of the tube",floor(oTube.GetTop(oFill) + oFill.Height),200)
	dnAssert("freezing is cold",stateOf(0),"Cold")
	dnAssert("the fill height of 15 degrees",floor(fillHeight(15)),100)
	dnAssert("the fahrenheit of 0",oFahrenheit.Text,"32 F")
