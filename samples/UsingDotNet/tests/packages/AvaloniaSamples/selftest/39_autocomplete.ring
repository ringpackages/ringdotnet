# the checks of 39_autocomplete.ring: run with  ring 39_autocomplete.ring --selftest

func selfTest

	dnAssert("sixteen items",oCountries.getProp("Count"),16)
	dnAssert("the box has the items",oBox.MinimumPrefixLength,1)
	oBox.Text = "au"
	typed()
	dnAssert("two countries start with au",oInfo.Text,"2 countries start with au")
	oBox.Text = "c"
	typed()
	dnAssert("three start with c",oInfo.Text,"3 countries start with c")
	oBox.Text = ""
	typed()
	dnAssert("an empty text",oInfo.Text,"")
	dnAssert("the watermark",oBox.Watermark,"Type a country")
