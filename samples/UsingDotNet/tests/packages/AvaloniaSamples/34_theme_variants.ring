# Themes: the application switches between the light and the dark variant of the Fluent theme; the window follows

load "avalonia.ring"
avUse()

oWindow = avWindow("Theme variants",360,220)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oText = avText("")
oText.FontSize = 18
oLight = new RadioButton()
oLight.Content = "Light"
oLight.GroupName = "theme"
oLight.setIsCheckedChangedEvent("themeChanged()")
oDark = new RadioButton()
oDark.Content = "Dark"
oDark.GroupName = "theme"
oDark.setIsCheckedChangedEvent("themeChanged()")
oPanel {
	Children.Add(avText("Choose a theme"))
	Children.Add(oLight)
	Children.Add(oDark)
	Children.Add(oText)
}
oLight.IsChecked = True

avRun(oWindow)

# --------------------------------------------------------------------------

# the theme variants are static values of the class ThemeVariant
func variant cName

	return dnType("Avalonia.Styling.ThemeVariant, Avalonia.Base").getProp(cName)

func themeChanged

	if oDark.IsChecked
		oAvApp.RequestedThemeVariant = variant("Dark")
	else
		oAvApp.RequestedThemeVariant = variant("Light")
	ok
	oText.Text = "The theme is " + oAvApp.ActualThemeVariant.ToString()
