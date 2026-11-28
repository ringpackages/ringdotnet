# A toggle button and a repeat button: the toggle keeps its state, the repeat button clicks again and again while it is held down

load "avalonia.ring"
avUse()

oWindow = avWindow("Toggle and repeat",380,230)
oPanel = avStack(10,16)
oWindow.Content = oPanel
nCount = 0
oToggle = new ToggleButton()
oToggle {
	Content = "Mute is off"
	setIsCheckedChangedEvent("toggled()")
}
oRepeat = new RepeatButton()
oRepeat {
	Content = "Hold me"
	Delay = 300
	Interval = 80
	setClickEvent("counted()")
}
oCount = avText("Clicks: 0")
oPanel {
	Children.Add(oToggle)
	Children.Add(oRepeat)
	Children.Add(oCount)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func toggled

	if oToggle.IsChecked
		oToggle.Content = "Mute is on"
	else
		oToggle.Content = "Mute is off"
	ok

func counted

	nCount++
	oCount.Text = "Clicks: " + nCount
