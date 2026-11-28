# A scroll viewer: a long list of lines in a small window; buttons scroll to the top and to the end

load "avalonia.ring"
avUse()

oWindow = avWindow("Scrolling",360,320)
oDock = new DockPanel()
oWindow.Content = oDock
oBar = avRow(6)
oBar.Margin = avThickness(6)
oDock.SetDock(oBar,"Top")
oBar {
	Children.Add(avButton("Top","toTop()"))
	Children.Add(avButton("End","toEnd()"))
}
oScroll = new ScrollViewer()
oLines = new StackPanel()
for nLine = 1 to 60
	oLines.Children.Add(avText("Line number " + nLine))
next
oScroll.Content = oLines
oDock {
	Children.Add(oBar)
	Children.Add(oScroll)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func toTop

	oScroll.ScrollToHome()

func toEnd

	oScroll.ScrollToEnd()
