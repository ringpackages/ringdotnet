# the checks of 02_button_click.ring: run with  ring 02_button_click.ring --selftest

func selfTest

	oEvent = (new RoutedEventArgs).@New([ :routedEvent = oButton.ClickEvent ])
	oButton.RaiseEvent(oEvent)
	oButton.RaiseEvent(oEvent)
	dnAssert("two clicks",oInfo.Text,"2 clicks")
	dnAssert("the counter",nClicks,2)
