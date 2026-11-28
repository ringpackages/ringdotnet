# A slider and a progress bar that follow each other: the ValueChanged event of the slider

load "avalonia.ring"
avUse()

oWindow = avWindow("Slider",360,180)
oPanel = new StackPanel()
oPanel {
	Spacing = 10
	Margin = avThickness(16)
}
oWindow.Content = oPanel
oSlider = new Slider()
oSlider {
	Minimum = 0
	Maximum = 100
	Value = 25
	setValueChangedEvent("moved()")
}
oText = avText("Value: 25")
oBar = new ProgressBar()
oBar {
	Minimum = 0
	Maximum = 100
	Value = 25
	Height = 20
}
oPanel {
	Children.Add(oSlider)
	Children.Add(oText)
	Children.Add(oBar)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func moved

	oText.Text = "Value: " + floor(oSlider.Value)
	oBar.Value = oSlider.Value
