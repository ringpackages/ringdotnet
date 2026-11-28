# the checks of 47_binding.ring: run with  ring 47_binding.ring --selftest

func selfTest

	dnAssert("the text follows the slider at the start",oValue.Text,"40")
	dnAssert("the bar follows the slider at the start",oBar.Value,40)
	oSlider.Value = 75
	dnAssert("the text follows the slider",oValue.Text,"75")
	dnAssert("the bar follows the slider",oBar.Value,75)
	oSlider.Value = 5
	dnAssert("the bar follows again",oBar.Value,5)
	dnAssert("the binding has its path",oValueBinding.Path,"Value")
