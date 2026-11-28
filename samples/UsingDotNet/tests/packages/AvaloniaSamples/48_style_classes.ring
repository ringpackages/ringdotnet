# Style classes: the Classes of a control choose styles of the theme (accent buttons, a heading); a check box adds and removes a class

load "avalonia.ring"
avUse()

oWindow = avWindow("Style classes",420,280)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oHeading = avText("A heading made with a class")
oHeading.Classes.Add("h1")
oNormal = avButton("A normal button","")
oAccent = avButton("An accent button","")
oAccent.Classes.Add("accent")
oSwitch = new CheckBox()
oSwitch.Content = "Make the first button an accent button"
oSwitch.setIsCheckedChangedEvent("switched()")
oPanel {
	Children.Add(oHeading)
	Children.Add(oNormal)
	Children.Add(oAccent)
	Children.Add(oSwitch)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func switched

	if oSwitch.IsChecked
		oNormal.Classes.Add("accent")
	else
		oNormal.Classes.Remove("accent")
	ok
