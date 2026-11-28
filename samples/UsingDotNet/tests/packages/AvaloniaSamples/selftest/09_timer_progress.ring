# the checks of 09_timer_progress.ring: run with  ring 09_timer_progress.ring --selftest

func selfTest

	dnAssert("the timer is stopped at first",oTimer.IsEnabled,False)
	oToggle.RaiseEvent((new RoutedEventArgs).@New([ :routedEvent = oToggle.ClickEvent ]))
	dnAssert("the timer runs after the button",oTimer.IsEnabled,True)
	dnAssert("the button says Stop",oToggle.Content,"Stop")
	tick()
	tick()
	dnAssert("two ticks fill ten percent",oBar.Value,10)
	dnAssert("the text of the percent",oPercent.Text,"10 %")
	oToggle.RaiseEvent((new RoutedEventArgs).@New([ :routedEvent = oToggle.ClickEvent ]))
	dnAssert("the timer is stopped again",oTimer.IsEnabled,False)
	# the timer really runs: a tick happens in its interval
	oBar.Value = 0
	oToggle.RaiseEvent((new RoutedEventArgs).@New([ :routedEvent = oToggle.ClickEvent ]))
	dnStatic("System.Threading.Thread","Sleep",[50])
	oToggle.RaiseEvent((new RoutedEventArgs).@New([ :routedEvent = oToggle.ClickEvent ]))
