# the checks of 48_style_classes.ring: run with  ring 48_style_classes.ring --selftest

func selfTest

	dnAssert("the heading has a class",oHeading.Classes.Contains("h1"),True)
	dnAssert("the accent button has a class",oAccent.Classes.Contains("accent"),True)
	dnAssert("the normal button has no class",oNormal.Classes.Contains("accent"),False)
	oSwitch.IsChecked = True
	dnAssert("the class was added",oNormal.Classes.Contains("accent"),True)
	oSwitch.IsChecked = False
	dnAssert("the class was removed",oNormal.Classes.Contains("accent"),False)
	dnAssert("the number of classes of the heading",oHeading.Classes.Count,1)
