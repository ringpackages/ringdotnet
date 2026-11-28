# A button counts its clicks (the Click event runs Ring code)

load "avalonia.ring"
avUse()

nClicks = 0
oWindow = avWindow("Click counter",300,150)
oPanel = new StackPanel()
oPanel {
	Spacing = 10
	Margin = avThickness(16)
}
oWindow.Content = oPanel
oInfo = avText("0 clicks")
oButton = avButton("Click me","clicked()")
oPanel {
	Children.Add(oInfo)
	Children.Add(oButton)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func clicked

	nClicks++
	oInfo.Text = "" + nClicks + " clicks"
