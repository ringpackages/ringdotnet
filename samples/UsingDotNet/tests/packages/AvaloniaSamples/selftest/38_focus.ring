# the checks of 38_focus.ring: run with  ring 38_focus.ring --selftest

func selfTest

	oFirst.Focus([])
	dnAssert("the first box has the focus",oFirst.IsFocused,True)
	dnAssert("the info",oInfo.Text,"Focus: First box")
	oSecond.Focus([])
	dnAssert("the focus moved",oSecond.IsFocused,True)
	dnAssert("the first box lost it",oFirst.IsFocused,False)
	dnAssert("three events: two got and one lost",nGot + nLost,3)
	avClick(oPanel.Children.toList()[4])
	dnAssert("the button moved the focus to the third box",oThird.IsFocused,True)
	dnAssert("the info follows",oInfo.Text,"Focus: Third box")
	dnAssert("the boxes are focusable",oFirst.Focusable,True)
