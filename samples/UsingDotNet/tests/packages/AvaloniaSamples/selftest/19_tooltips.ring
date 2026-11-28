# the checks of 19_tooltips.ring: run with  ring 19_tooltips.ring --selftest

func selfTest

	dnAssert("the tip of the save button",oTip.GetTip(oSave),"Save the document (Ctrl+S)")
	dnAssert("the tip of the open button",oTip.GetTip(oOpen),"Open a document (Ctrl+O)")
	dnAssert("the tip of the quit button",oTip.GetTip(oQuit),"Close the program")
	dnAssert("the delay of a tip",oTip.GetShowDelay(oSave),200)
