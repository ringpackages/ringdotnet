# the checks of 41_flyout.ring: run with  ring 41_flyout.ring --selftest

func selfTest

	dnAssert("the button has a flyout",oMenuButton.Flyout.isNull(),False)
	dnAssert("the flyout is closed",oFlyout.IsOpen,False)
	oFlyout.ShowAt(oMenuButton)
	dnAssert("the flyout opens at the button",oFlyout.IsOpen,True)
	avClick(oChoices.Children.toList()[2])
	dnAssert("the answer",oAnswer.Text,"The file was kept")
	dnAssert("the flyout closed",oFlyout.IsOpen,False)
	oFlyout.ShowAt(oMenuButton)
	avClick(oChoices.Children.toList()[1])
	dnAssert("another answer",oAnswer.Text,"The file was deleted")
