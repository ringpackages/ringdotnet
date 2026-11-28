# the checks of 24_dialogs.ring: run with  ring 24_dialogs.ring --selftest

func selfTest

	ask()
	dnAssert("the dialog is open",oDialog.IsVisible,True)
	dnAssert("the title of the dialog",oDialog.Title,"Question")
	oButtons = oDialog.Content.Children.toList()[2]
	avClick(oButtons.Children.toList()[1])
	dnAssert("the answer",cAnswer,"Yes")
	dnAssert("the text of the main window",oAnswer.Text,"You said: Yes")
	dnAssert("the dialog is closed",oDialog.IsVisible,False)
	ask()
	oButtons = oDialog.Content.Children.toList()[2]
	avClick(oButtons.Children.toList()[2])
	dnAssert("another answer",oAnswer.Text,"You said: No")
	dnAssert("the main window is still open",oWindow.IsVisible,True)
