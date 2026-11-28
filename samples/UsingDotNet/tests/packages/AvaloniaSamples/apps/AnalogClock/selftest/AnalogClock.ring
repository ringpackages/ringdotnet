# the checks of AnalogClock.ring: run with  ring AnalogClock.ring --selftest

func selfTest

	dnAssert("the clock has a time",len(oDigital.Text),8)
	showTime(3,0,0)
	dnAssert("the digital time",oDigital.Text,"03:00:00")
	dnAssert("at three the hour hand points to the right: x",floor(oHour.EndPoint.X + 0.5),nCenter + 70)
	dnAssert("at three the hour hand points to the right: y",floor(oHour.EndPoint.Y + 0.5),nCenter)
	showTime(12,0,0)
	dnAssert("at twelve the hour hand points up",floor(oHour.EndPoint.Y + 0.5),nCenter - 70)
	showTime(6,30,30)
	dnAssert("at thirty seconds the second hand points down",floor(oSecond.EndPoint.Y + 0.5),nCenter + 115)
	dnAssert("at half past the minute hand points down",floor(oMinute.EndPoint.Y + 0.5) > nCenter + 90,True)
	showTime(9,15,0)
	dnAssert("at quarter past the minute hand points to the right",floor(oMinute.EndPoint.X + 0.5),nCenter + 100)
	dnAssert("at nine the hour hand (plus a quarter hour) is on the left",oHour.EndPoint.X < nCenter - 60,True)
	dnAssert("the face has twelve marks and three hands",oCanvas.Children.Count,16)
	dnAssert("a point on the circle",floor(pointAt(90,100)[1] + 0.5),nCenter + 100)
