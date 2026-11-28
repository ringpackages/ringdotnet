# the checks of 35_toggle_repeat.ring: run with  ring 35_toggle_repeat.ring --selftest

func selfTest

	dnAssert("the toggle is off",oToggle.IsChecked,False)
	oToggle.IsChecked = True
	dnAssert("the toggle is on",oToggle.Content,"Mute is on")
	oToggle.IsChecked = False
	dnAssert("the toggle is off again",oToggle.Content,"Mute is off")
	dnAssert("the delay of the repeat button",oRepeat.Delay,300)
	dnAssert("the interval of the repeat button",oRepeat.Interval,80)
	avClick(oRepeat)
	avClick(oRepeat)
	avClick(oRepeat)
	dnAssert("three clicks",oCount.Text,"Clicks: 3")
