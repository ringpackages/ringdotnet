# the checks of 34_theme_variants.ring: run with  ring 34_theme_variants.ring --selftest

func selfTest

	dnAssert("the light theme",oText.Text,"The theme is Light")
	oDark.IsChecked = True
	dnAssert("the dark theme",oText.Text,"The theme is Dark")
	dnAssert("the application has it",oAvApp.ActualThemeVariant.ToString(),"Dark")
	dnAssert("the window has it",oWindow.ActualThemeVariant.ToString(),"Dark")
	oLight.IsChecked = True
	dnAssert("back to light",oText.Text,"The theme is Light")
