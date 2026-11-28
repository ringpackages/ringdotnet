# the checks of UnitConverter.ring: run with  ring UnitConverter.ring --selftest

func selfTest

	avPump()
	dnAssert("three kinds",oKind.Items.Count,3)
	dnAssert("the units of the length",oFrom.Items.Count,6)
	dnAssert("1 meter in kilometers",convertValue(1,"Meter","Kilometer",1000),1)
	dnAssert("1 mile in feet",floor(convertValue(1,"Mile","Foot",1) + 0.5),5280)
	dnAssert("1 inch in centimeters",convertValue(1,"Inch","Centimeter",1),2.54)
	dnAssert("1 kilogram in grams",convertValue(2,"Kilogram","Gram",1),1000)
	dnAssert("1 pound in ounces",floor(convertValue(2,"Pound","Ounce",1) + 0.5),16)
	dnAssert("1 gallon in cups",floor(convertValue(3,"Gallon (US)","Cup (US)",1) + 0.5),16)
	oValue.Value = 5
	oFrom.SelectedItem = "Kilometer"
	oTo.SelectedItem = "Meter"
	avPump()
	dnAssert("the result text",oResult.Text,"5 Kilometer = 5000 Meter")
	oKind.SelectedIndex = 1
	avPump()
	dnAssert("the weight units",oFrom.Items.Count,4)
	dnAssert("the first weight units",oFrom.SelectedItem + "," + oTo.SelectedItem,"Gram,Kilogram")
	dnAssert("the text of a weight",oResult.Text,"5 Gram = 0.005 Kilogram")
