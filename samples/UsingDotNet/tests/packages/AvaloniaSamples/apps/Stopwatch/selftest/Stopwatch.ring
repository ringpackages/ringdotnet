# the checks of Stopwatch.ring: run with  ring Stopwatch.ring --selftest

func selfTest

	dnAssert("the time format",formatTime(83450),"01:23.45")
	dnAssert("less than a minute",formatTime(5030),"00:05.03")
	dnAssert("at the start",oTime.Text,"00:00.00")
	avClick(oStart)
	dnAssert("the watch runs",oWatch.IsRunning,True)
	dnAssert("the button says Stop",oStart.Content,"Stop")
	dnStatic("System.Threading.Thread","Sleep",[120])
	lap()
	dnAssert("a lap",oLaps.Items.Count,1)
	dnAssert("the lap is at least 100 milliseconds",aLaps[1] >= 100,True)
	avClick(oStart)
	dnAssert("the watch is stopped",oWatch.IsRunning,False)
	refresh()
	dnAssert("the time shows what was measured",oTime.Text != "00:00.00",True)
	avClick(oReset)
	dnAssert("reset",oTime.Text,"00:00.00")
	dnAssert("the laps are cleared",oLaps.Items.Count,0)
