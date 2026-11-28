# Reaction test: wait for the red box to turn green and click as fast as you can; clicking too early is a false start; the best time is kept

load "../../avalonia.ring"
avUse()

dnImport("System.Diagnostics")
cState = "idle"          # idle, waiting, ready, early, result
oWatch = new Stopwatch()
nLast = 0
nBest = 0
nAttempts = 0

oWindow = avWindow("Reaction test",420,340)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oBox = new Border()
oBox {
	Height = 150
	CornerRadius = (new CornerRadius).Parse("10")
	Background = avBrush("#2E86AB")
}
oMessage = avText("Click to start")
oMessage.FontSize = 22
oMessage.Foreground = avBrush("White")
oMessage.HorizontalAlignment = "Center"
oMessage.VerticalAlignment = "Center"
oBox.Child = oMessage
oBox.setPointerPressedEvent("boxClicked()")
oStats = avText("")
oWait = new DispatcherTimer()
oWait.setTickEvent("turnGreen()")
oPanel {
	Children.Add(oBox)
	Children.Add(oStats)
}
showStats()

avRun(oWindow)

# --------------------------------------------------------------------------

func showStats

	if nAttempts = 0
		oStats.Text = "No attempts yet"
	else
		oStats.Text = "Last: " + nLast + " ms   Best: " + nBest + " ms   Attempts: " + nAttempts
	ok

# a click on the box
func boxClicked

	press()

func press

	switch cState
	on "idle"
		startWaiting()
	on "result"
		startWaiting()
	on "early"
		startWaiting()
	on "waiting"
		oWait.Stop()
		cState = "early"
		oBox.Background = avBrush("#E9C46A")
		oMessage.Text = "Too early! Click to try again"
	on "ready"
		oWatch.Stop()
		nLast = oWatch.ElapsedMilliseconds
		nAttempts++
		if nBest = 0 or nLast < nBest
			nBest = nLast
		ok
		cState = "result"
		oBox.Background = avBrush("#2E86AB")
		oMessage.Text = "" + nLast + " ms! Click to try again"
		showStats()
	off

# the box is red; it turns green after a random time of one to three seconds
func startWaiting

	cState = "waiting"
	oBox.Background = avBrush("#C73E1D")
	oMessage.Text = "Wait for green..."
	oWait.Interval = dnStatic("System.TimeSpan","FromMilliseconds",[1000 + random(2000)])
	oWait.Start()

func turnGreen

	oWait.Stop()
	cState = "ready"
	oBox.Background = avBrush("#2A9D8F")
	oMessage.Text = "Click now!"
	oWatch.Reset()
	oWatch.Start()
