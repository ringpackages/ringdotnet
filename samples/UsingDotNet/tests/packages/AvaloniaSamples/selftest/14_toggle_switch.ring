# the checks of 14_toggle_switch.ring: run with  ring 14_toggle_switch.ring --selftest

func selfTest

	dnAssert("no switch is on at first",oStatus.Text,"0 of 3 switches are on")
	oWifi.IsChecked = True
	oBluetooth.IsChecked = True
	dnAssert("two switches are on",oStatus.Text,"2 of 3 switches are on")
	oAirplane.IsChecked = True
	dnAssert("the airplane mode turns the others off",oWifi.IsChecked,False)
	dnAssert("and disables them",oWifi.IsEnabled,False)
	dnAssert("one switch is on",oStatus.Text,"1 of 3 switches are on")
	oAirplane.IsChecked = False
	dnAssert("the switches work again",oBluetooth.IsEnabled,True)
	dnAssert("the text of a state",oWifi.OffContent,"Wi-Fi: off")
