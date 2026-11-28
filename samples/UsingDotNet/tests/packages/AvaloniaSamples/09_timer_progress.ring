# A timer (DispatcherTimer) fills a progress bar; a button starts and stops it

load "avalonia.ring"
avUse()

oWindow = avWindow("Timer",360,180)
oPanel = new StackPanel()
oPanel {
	Spacing = 10
	Margin = avThickness(16)
}
oWindow.Content = oPanel
oBar = new ProgressBar()
oBar {
	Minimum = 0
	Maximum = 100
	Height = 20
}
oPercent = avText("0 %")
oToggle = avButton("Start","toggle()")
oTimer = new DispatcherTimer()
oTimer {
	Interval = dnStatic("System.TimeSpan","FromMilliseconds",[100])
	setTickEvent("tick()")
}
oPanel {
	Children.Add(oBar)
	Children.Add(oPercent)
	Children.Add(oToggle)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func toggle

	if oTimer.IsEnabled
		oTimer.Stop()
		oToggle.Content = "Start"
	else
		oTimer.Start()
		oToggle.Content = "Stop"
	ok

func tick

	if oBar.Value >= 100
		oTimer.Stop()
		oToggle.Content = "Start"
		oBar.Value = 0
	else
		oBar.Value += 5
	ok
	oPercent.Text = "" + floor(oBar.Value) + " %"
