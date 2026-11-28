# Keyboard shortcuts: Ctrl+N, Ctrl+S and Ctrl+Q with the KeyDown event of the window (the key and its modifiers)

load "avalonia.ring"
avUse()

oWindow = avWindow("Shortcuts",400,240)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oLast = avText("Press Ctrl+N, Ctrl+S or Ctrl+Q")
oLast.FontSize = 18
oLog = new ListBox()
oLog.Height = 110
oPanel {
	Children.Add(oLast)
	Children.Add(oLog)
}
oWindow.setKeyDownEvent("shortcut(aDotNetArgs[2].Key,aDotNetArgs[2].KeyModifiers)")

avRun(oWindow)

# --------------------------------------------------------------------------

# the name of a command for a key and its modifiers ("" when it is not a shortcut)
func commandOf cKey, cModifiers

	cKey = "" + cKey
	cModifiers = "" + cModifiers
	if substr(cModifiers,"Control") = 0
		return ""
	ok
	switch cKey
	on "N"
		return "New"
	on "S"
		return "Save"
	on "Q"
		return "Quit"
	off
	return ""

func shortcut cKey, cModifiers

	cCommand = commandOf(cKey,cModifiers)
	if cCommand != ""
		oLast.Text = cCommand + " (Ctrl+" + cKey + ")"
		oLog.Items.Add(cCommand)
	ok
