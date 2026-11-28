# the checks of TipCalculator.ring: run with  ring TipCalculator.ring --selftest

func selfTest

	dnAssert("the tip of 80 at 15 percent",oTip.Text,"Tip: 12.00")
	dnAssert("the total",oTotal.Text,"Total: 92.00")
	dnAssert("each of two people pays",oEach.Text,"Each pays: 46.00")
	oPeople.Value = 3
	dnAssert("three people",oEach.Text,"Each pays: 30.67")
	oPercent.Value = 20
	dnAssert("another tip",oTip.Text,"Tip: 16.00")
	dnAssert("the text of the percent",oPercentText.Text,"Tip: 20 %")
	oBill.Value = 45.5
	dnAssert("a bill with cents",oTotal.Text,"Total: 54.60")
	dnAssert("the tip function",tipOf(200,10),20)
