# A carousel: one page at a time; the buttons go to the next and the previous page

load "avalonia.ring"
avUse()

oWindow = avWindow("Carousel",380,260)
oDock = new DockPanel()
oWindow.Content = oDock
oBar = avRow(8)
oBar.Margin = avThickness(8)
oBar.HorizontalAlignment = "Center"
oBar {
	Children.Add(avButton("Previous","previousPage()"))
	Children.Add(avButton("Next","nextPage()"))
}
oDock.SetDock(oBar,"Bottom")
oPages = new Carousel()
aColors = ["#E07A5F","#81B29A","#3D405B","#F2CC8F"]
nPage = 0
for cColor in aColors
	nPage++
	oPage = new Border()
	oPage.Background = avBrush(cColor)
	oLabel = avText("Page " + nPage)
	oLabel.FontSize = 32
	oLabel.Foreground = avBrush("White")
	oLabel.HorizontalAlignment = "Center"
	oLabel.VerticalAlignment = "Center"
	oPage.Child = oLabel
	oPages.Items.Add(oPage)
next
oPages.SelectedIndex = 0
oInfo = avText("Page 1 of 4")
oInfo.HorizontalAlignment = "Center"
oDock {
	Children.Add(oBar)
	Children.Add(oPages)
}
oBar.Children.Add(oInfo)

avRun(oWindow)

# --------------------------------------------------------------------------

func nextPage

	oPages.@Next()
	showPage()

func previousPage

	oPages.Previous()
	showPage()

func showPage

	oInfo.Text = "Page " + (oPages.SelectedIndex + 1) + " of " + oPages.Items.Count
