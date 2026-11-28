# The smallest Avalonia program: a window with a text

load "avalonia.ring"
avUse()

oWindow = avWindow("Hello Avalonia",360,160)
oText = avText("Hello from Avalonia and Ring")
oText.FontSize = 22
oText.HorizontalAlignment = "Center"
oText.VerticalAlignment = "Center"
oWindow.Content = oText

avRun(oWindow)
