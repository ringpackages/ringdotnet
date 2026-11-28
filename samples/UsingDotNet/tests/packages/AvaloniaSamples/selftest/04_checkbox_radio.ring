# the checks of 04_checkbox_radio.ring: run with  ring 04_checkbox_radio.ring --selftest

func selfTest

	dnAssert("the start size",oSample.FontSize,14)
	oBold.IsChecked = True
	dnAssert("bold",oSample.FontWeight,"Bold")
	oItalic.IsChecked = True
	dnAssert("italic",oSample.FontStyle,"Italic")
	oLarge.IsChecked = True
	dnAssert("large",oSample.FontSize,28)
	dnAssert("a radio button of a group unchecks the other",oSmall.IsChecked,False)
	oBold.IsChecked = False
	dnAssert("not bold",oSample.FontWeight,"Normal")
