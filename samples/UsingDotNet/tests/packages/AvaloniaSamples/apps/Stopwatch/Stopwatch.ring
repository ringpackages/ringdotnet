# Stopwatch: start, stop, lap and reset; the time is read from a .NET Stopwatch and shown every 50 milliseconds

load "../../avalonia.ring"
avUse()

dnImport("System.Diagnostics")
oWatch = new Stopwatch()
aLaps = []
nLastLap = 0

oWindow = avWindow("Stopwatch",340,380)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oTime = avText("00:00.00")
oTime.FontSize = 48
oTime.HorizontalAlignment = "Center"
oStart = avButton("Start","startStop()")
oLap = avButton("Lap","lap()")
oReset = avButton("Reset","reset()")
oBar = avRow(8)
oBar.HorizontalAlignment = "Center"
oBar {
	Children.Add(oStart)
	Children.Add(oLap)
	Children.Add(oReset)
}
oLaps = new ListBox()
oLaps.Height = 160
oPanel {
	Children.Add(oTime)
	Children.Add(oBar)
	Children.Add(oLaps)
}
oTimer = new DispatcherTimer()
oTimer.Interval = dnStatic("System.TimeSpan","FromMilliseconds",[50])
oTimer.setTickEvent("refresh()")
oTimer.Start()

avRun(oWindow)

# --------------------------------------------------------------------------

# milliseconds as minutes:seconds.hundredths
func formatTime nMilliseconds

	nMinutes = floor(nMilliseconds / 60000)
	nSeconds = floor((nMilliseconds % 60000) / 1000)
	nHundredths = floor((nMilliseconds % 1000) / 10)
	return two(nMinutes) + ":" + two(nSeconds) + "." + two(nHundredths)

func two nNumber

	if nNumber < 10
		return "0" + nNumber
	ok
	return "" + nNumber

func refresh

	oTime.Text = formatTime(oWatch.ElapsedMilliseconds)

func startStop

	if oWatch.IsRunning
		oWatch.Stop()
		oStart.Content = "Start"
	else
		oWatch.Start()
		oStart.Content = "Stop"
	ok

func lap

	nNow = oWatch.ElapsedMilliseconds
	aLaps + nNow
	oLaps.Items.Add("Lap " + len(aLaps) + "   " + formatTime(nNow) + "   (+" + formatTime(nNow - nLastLap) + ")")
	nLastLap = nNow

func reset

	oWatch.Reset()
	oStart.Content = "Start"
	aLaps = []
	nLastLap = 0
	oLaps.Items.Clear()
	refresh()
