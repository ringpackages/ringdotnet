# the checks of ReactionTest.ring: run with  ring ReactionTest.ring --selftest

func selfTest

	dnAssert("the start text",oMessage.Text,"Click to start")
	press()
	dnAssert("waiting",cState,"waiting")
	dnAssert("the timer runs",oWait.IsEnabled,True)
	dnAssert("the box is red",oBox.Background.Color.R,199)
	# a click while waiting is a false start
	press()
	dnAssert("too early",cState,"early")
	dnAssert("the timer stopped",oWait.IsEnabled,False)
	# a new try: the box turns green and a click gives a time
	press()
	oWait.Stop()
	turnGreen()
	dnAssert("ready",cState,"ready")
	dnAssert("the box is green",oBox.Background.Color.G,157)
	dnStatic("System.Threading.Thread","Sleep",[60])
	press()
	dnAssert("a result",cState,"result")
	dnAssert("the time is at least 50 milliseconds",nLast >= 50,True)
	dnAssert("an attempt was counted",nAttempts,1)
	dnAssert("the best time is the last one",nBest,nLast)
	dnAssert("the statistics",substr(oStats.Text,"Attempts: 1") > 0,True)
	# a click on the box with a real pointer event handler
	press()
	oWait.Stop()
	dnAssert("a new try starts after a result",cState,"waiting")
