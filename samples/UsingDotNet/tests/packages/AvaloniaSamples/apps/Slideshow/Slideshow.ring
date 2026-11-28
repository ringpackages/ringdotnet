# Slideshow: colored slides with titles in a carousel; Play changes the slide with a timer; the dots show where you are

load "../../avalonia.ring"
avUse()

aSlides = [["Welcome","#2E86AB"],["Objects","#F18F01"],["Windows","#2A9D8F"],["Events","#8E44AD"],["Thank you","#C73E1D"]]
nSlide = 1

oWindow = avWindow("Slideshow",460,360)
oDock = new DockPanel()
oWindow.Content = oDock
oBar = avRow(8)
oBar.HorizontalAlignment = "Center"
oBar.Margin = avThickness(8)
oPlay = avButton("Play","togglePlay()")
oBar {
	Children.Add(avButton("Previous","previousSlide()"))
	Children.Add(oPlay)
	Children.Add(avButton("Next","nextSlide()"))
}
oDock.SetDock(oBar,"Bottom")
oDots = avRow(6)
oDots.HorizontalAlignment = "Center"
oDock.SetDock(oDots,"Bottom")
aDots = []
for nDot = 1 to len(aSlides)
	oDot = new Ellipse()
	oDot.Width = 12
	oDot.Height = 12
	oDots.Children.Add(oDot)
	aDots + oDot
next
oSlideView = new Border()
oTitle = avText("")
oTitle.FontSize = 40
oTitle.Foreground = avBrush("White")
oTitle.HorizontalAlignment = "Center"
oTitle.VerticalAlignment = "Center"
oSlideView.Child = oTitle
oDock {
	Children.Add(oBar)
	Children.Add(oDots)
	Children.Add(oSlideView)
}
oTimer = new DispatcherTimer()
oTimer.Interval = dnStatic("System.TimeSpan","FromSeconds",[2])
oTimer.setTickEvent("nextSlide()")
showSlide()

avRun(oWindow)

# --------------------------------------------------------------------------

func showSlide

	oTitle.Text = aSlides[nSlide][1]
	oSlideView.Background = avBrush(aSlides[nSlide][2])
	for nDot = 1 to len(aDots)
		if nDot = nSlide
			aDots[nDot].Fill = avBrush("#333333")
		else
			aDots[nDot].Fill = avBrush("#CCCCCC")
		ok
	next

func nextSlide

	nSlide++
	if nSlide > len(aSlides)
		nSlide = 1
	ok
	showSlide()

func previousSlide

	nSlide--
	if nSlide < 1
		nSlide = len(aSlides)
	ok
	showSlide()

func togglePlay

	if oTimer.IsEnabled
		oTimer.Stop()
		oPlay.Content = "Play"
	else
		oTimer.Start()
		oPlay.Content = "Pause"
	ok
