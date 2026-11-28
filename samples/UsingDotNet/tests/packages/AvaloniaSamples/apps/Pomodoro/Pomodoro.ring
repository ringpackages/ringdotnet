# Pomodoro: work sessions and breaks; the timer counts the seconds, a ring (a ProgressBar) shows the time that is left and the sessions are counted

load "../../avalonia.ring"
avUse()

nWork = 25 * 60
nShort = 5 * 60
nLong = 15 * 60
cMode = "Work"
nLeft = nWork
nSessions = 0

oWindow = avWindow("Pomodoro",360,330)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oMode = avText("")
oMode.FontSize = 20
oMode.HorizontalAlignment = "Center"
oTime = avText("")
oTime.FontSize = 56
oTime.HorizontalAlignment = "Center"
oBar = new ProgressBar()
oBar {
	Minimum = 0
	Maximum = 100
	Height = 12
}
oCount = avText("")
oCount.HorizontalAlignment = "Center"
oStart = avButton("Start","startPause()")
oRow = avRow(8)
oRow.HorizontalAlignment = "Center"
oRow {
	Children.Add(oStart)
	Children.Add(avButton("Skip","skip()"))
	Children.Add(avButton("Reset","reset()"))
}
oPanel {
	Children.Add(oMode)
	Children.Add(oTime)
	Children.Add(oBar)
	Children.Add(oRow)
	Children.Add(oCount)
}
oTimer = new DispatcherTimer()
oTimer.Interval = dnStatic("System.TimeSpan","FromSeconds",[1])
oTimer.setTickEvent("tick()")
show()

avRun(oWindow)

# --------------------------------------------------------------------------

func two nNumber

	if nNumber < 10
		return "0" + nNumber
	ok
	return "" + nNumber

func lengthOf cWhat

	switch cWhat
	on "Work"
		return nWork
	on "Short break"
		return nShort
	off
	return nLong

func show

	nTotal = lengthOf(cMode)
	oMode.Text = cMode
	oTime.Text = two(floor(nLeft / 60)) + ":" + two(nLeft % 60)
	oBar.Value = nLeft * 100 / nTotal
	oCount.Text = "Sessions done: " + nSessions

# what comes after a mode: after work a short break (a long one after four sessions), after a break work
func nextMode

	if cMode = "Work"
		nSessions++
		if nSessions % 4 = 0
			cMode = "Long break"
		else
			cMode = "Short break"
		ok
	else
		cMode = "Work"
	ok
	nLeft = lengthOf(cMode)

func tick

	nLeft--
	if nLeft <= 0
		nextMode()
	ok
	show()

func startPause

	if oTimer.IsEnabled
		oTimer.Stop()
		oStart.Content = "Resume"
	else
		oTimer.Start()
		oStart.Content = "Pause"
	ok

func skip

	nextMode()
	show()

func reset

	oTimer.Stop()
	cMode = "Work"
	nLeft = nWork
	nSessions = 0
	oStart.Content = "Start"
	show()
