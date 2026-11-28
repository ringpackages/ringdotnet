# the checks of Countdown.ring: run with  ring Countdown.ring --selftest

func selfTest

	dnAssert("the start time",oDisplay.Text,"01:30")
	dnAssert("the clock format",clock(605),"10:05")
	avClick(oStart)
	dnAssert("the timer runs",oTimer.IsEnabled,True)
	dnAssert("the button says Pause",oStart.Content,"Pause")
	tick()
	tick()
	dnAssert("two seconds passed",oDisplay.Text,"01:28")
	dnAssert("the bar follows",floor(oBar.Value),97)
	avClick(oStart)
	dnAssert("pause",oTimer.IsEnabled,False)
	dnAssert("the button says Resume",oStart.Content,"Resume")
	oMinutes.Value = 0
	oSeconds.Value = 2
	dnAssert("a new time resets the countdown",oDisplay.Text,"00:02")
	avClick(oStart)
	tick()
	tick()
	dnAssert("the end",oDisplay.Text,"Time is up!")
	dnAssert("the timer stops",oTimer.IsEnabled,False)
	avClick(oReset)
	dnAssert("reset",oDisplay.Text,"00:02")
