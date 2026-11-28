# the checks of Pomodoro.ring: run with  ring Pomodoro.ring --selftest

func selfTest

	dnAssert("the first session is work",oMode.Text,"Work")
	dnAssert("twenty five minutes",oTime.Text,"25:00")
	avClick(oStart)
	dnAssert("the timer runs",oTimer.IsEnabled,True)
	tick()
	tick()
	dnAssert("two seconds passed",oTime.Text,"24:58")
	avClick(oStart)
	dnAssert("pause",oTimer.IsEnabled,False)
	# the end of a work session starts a short break
	nLeft = 1
	tick()
	dnAssert("a break after work",oMode.Text,"Short break")
	dnAssert("the break is five minutes",oTime.Text,"05:00")
	dnAssert("a session is counted",oCount.Text,"Sessions done: 1")
	skip()
	dnAssert("work after a break",oMode.Text,"Work")
	# after the fourth work session comes a long break
	skip()
	skip()
	skip()
	skip()
	skip()
	dnAssert("three sessions have been done",nSessions,4)
	dnAssert("a long break after four sessions",oMode.Text,"Long break")
	dnAssert("the long break is fifteen minutes",oTime.Text,"15:00")
	avClick(oRow.Children.toList()[3])
	dnAssert("reset",oTime.Text,"25:00")
	dnAssert("the sessions start again",nSessions,0)
