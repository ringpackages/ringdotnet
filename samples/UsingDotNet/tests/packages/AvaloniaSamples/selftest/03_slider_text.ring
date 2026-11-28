# the checks of 03_slider_text.ring: run with  ring 03_slider_text.ring --selftest

func selfTest

	dnAssert("the start value",oText.Text,"Value: 25")
	oSlider.Value = 80
	dnAssert("the text follows the slider",oText.Text,"Value: 80")
	dnAssert("the progress bar follows the slider",oBar.Value,80)
	oSlider.Value = 500
	dnAssert("the slider keeps its maximum",oSlider.Value,100)
	dnAssert("the text shows the maximum",oText.Text,"Value: 100")
