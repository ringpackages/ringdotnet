# Countdown: set minutes and seconds, start, pause and reset; the timer ticks every second and the bar shows what is left

load "../../avalonia.ring"
avUse()

nTotal = 0          # the seconds at the start
nLeft = 0           # the seconds that are left

oWindow = avWindow("Countdown",360,300)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oMinutes = box(1,0,99)
oSeconds = box(30,0,59)
oDisplay = avText("01:30")
oDisplay.FontSize = 54
oDisplay.HorizontalAlignment = "Center"
oBar = new ProgressBar()
oBar {
	Minimum = 0
	Maximum = 100
	Height = 12
}
oStart = avButton("Start","startPause()")
oReset = avButton("Reset","reset()")
oRow = avRow(8)
oRow {
	Children.Add(avText("Minutes"))
	Children.Add(oMinutes)
	Children.Add(avText("Seconds"))
	Children.Add(oSeconds)
}
oButtons = avRow(8)
oButtons.HorizontalAlignment = "Center"
oButtons {
	Children.Add(oStart)
	Children.Add(oReset)
}
oPanel {
	Children.Add(oRow)
	Children.Add(oDisplay)
	Children.Add(oBar)
	Children.Add(oButtons)
}
oTimer = new DispatcherTimer()
oTimer.Interval = dnStatic("System.TimeSpan","FromSeconds",[1])
oTimer.setTickEvent("tick()")
reset()

avRun(oWindow)

# --------------------------------------------------------------------------

func box nValue, nMinimum, nMaximum

	oBox = new NumericUpDown()
	oBox {
		Minimum = nMinimum
		Maximum = nMaximum
		Value = nValue
		Width = 80
		setValueChangedEvent("reset()")
	}
	return oBox

func two nNumber

	if nNumber < 10
		return "0" + nNumber
	ok
	return "" + nNumber

# seconds as minutes:seconds
func clock nSeconds

	return two(floor(nSeconds / 60)) + ":" + two(nSeconds % 60)

func show

	oDisplay.Text = clock(nLeft)
	if nTotal > 0
		oBar.Value = nLeft * 100 / nTotal
	else
		oBar.Value = 0
	ok

func reset

	if not isobject(oStart)
		return
	ok
	oTimer.Stop()
	oStart.Content = "Start"
	nTotal = floor(oMinutes.Value) * 60 + floor(oSeconds.Value)
	nLeft = nTotal
	show()

func startPause

	if oTimer.IsEnabled
		oTimer.Stop()
		oStart.Content = "Resume"
	but nLeft > 0
		oTimer.Start()
		oStart.Content = "Pause"
	ok

func tick

	if nLeft > 0
		nLeft--
	ok
	show()
	if nLeft = 0
		oTimer.Stop()
		oStart.Content = "Start"
		oDisplay.Text = "Time is up!"
	ok
