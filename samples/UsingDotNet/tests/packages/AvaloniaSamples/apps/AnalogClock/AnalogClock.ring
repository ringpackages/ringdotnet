# An analog clock: a face with twelve marks and three hands (lines) that turn every second; the digital time is shown below

load "../../avalonia.ring"
avUse()

nCenter = 150
nRadius = 130

oWindow = avWindow("Analog clock",320,380)
oPanel = avStack(6,6)
oWindow.Content = oPanel
oCanvas = new Canvas()
oCanvas {
	Width = 300
	Height = 300
}
oFace = new Ellipse()
oFace {
	Width = nRadius * 2 + 20
	Height = nRadius * 2 + 20
	Fill = avBrush("#FDF6E3")
	Stroke = avBrush("#333333")
	StrokeThickness = 4
}
oCanvas.SetLeft(oFace,nCenter - nRadius - 10)
oCanvas.SetTop(oFace,nCenter - nRadius - 10)
oCanvas.Children.Add(oFace)
for nMark = 0 to 11
	nAngle = nMark * 30
	nLong = 12
	if nMark % 3 = 0
		nLong = 20
	ok
	oMark = hand(nAngle,nRadius - nLong,nRadius,"#333333",3)
	oCanvas.Children.Add(oMark)
next
oHour = hand(0,0,70,"#222222",8)
oMinute = hand(0,0,100,"#222222",5)
oSecond = hand(0,0,115,"#C73E1D",2)
oCanvas {
	Children.Add(oHour)
	Children.Add(oMinute)
	Children.Add(oSecond)
}
oDigital = avText("")
oDigital.FontSize = 24
oDigital.HorizontalAlignment = "Center"
oPanel {
	Children.Add(oCanvas)
	Children.Add(oDigital)
}
oTimer = new DispatcherTimer()
oTimer.Interval = dnStatic("System.TimeSpan","FromSeconds",[1])
oTimer.setTickEvent("tickNow()")
oTimer.Start()
tickNow()

avRun(oWindow)

# --------------------------------------------------------------------------

# a point on the circle of a radius: the angle goes clockwise from twelve o'clock, in degrees
func pointAt nAngle, nLength

	nRadians = nAngle * 3.14159265358979 / 180
	return [nCenter + nLength * sin(nRadians),nCenter - nLength * cos(nRadians)]

# a line at an angle from a distance of the center to another
func hand nAngle, nFrom, nTo, cColor, nThickness

	oLine = new Line()
	oLine.Stroke = avBrush(cColor)
	oLine.StrokeThickness = nThickness
	oLine.StrokeLineCap = "Round"
	setHand(oLine,nAngle,nFrom,nTo)
	return oLine

func setHand oLine, nAngle, nFrom, nTo

	aStart = pointAt(nAngle,nFrom)
	aEnd = pointAt(nAngle,nTo)
	oLine.StartPoint = (new Point).@New([ :x = aStart[1], :y = aStart[2] ])
	oLine.EndPoint = (new Point).@New([ :x = aEnd[1], :y = aEnd[2] ])

# the hands show a time
func showTime nHours, nMinutes, nSeconds

	setHand(oSecond,nSeconds * 6,0,115)
	setHand(oMinute,nMinutes * 6 + nSeconds / 10,0,100)
	setHand(oHour,(nHours % 12) * 30 + nMinutes / 2,0,70)
	oDigital.Text = two(nHours) + ":" + two(nMinutes) + ":" + two(nSeconds)

func two nNumber

	if nNumber < 10
		return "0" + nNumber
	ok
	return "" + nNumber

func tickNow

	oNow = dnStatic("System.DateTime","get_Now",[])
	showTime(oNow.Hour,oNow.Minute,oNow.Second)
