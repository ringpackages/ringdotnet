# the checks of 20_context_menu.ring: run with  ring 20_context_menu.ring --selftest

func selfTest

	dnAssert("four entries (one is a separator)",oBox.ContextMenu.Items.Count,4)
	avClick(oUpper)
	dnAssert("upper case",oBox.Text,"RIGHT CLICK HERE")
	avClick(oLower)
	dnAssert("lower case",oBox.Text,"right click here")
	avClick(oClear)
	dnAssert("clear",textNow(),"")
	dnAssert("three commands were used",oInfo.Text,"Commands used: 3")
