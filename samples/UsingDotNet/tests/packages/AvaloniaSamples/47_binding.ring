# Bindings: a text that follows the value of a slider, with no code that runs when the slider moves (the binding of Avalonia does the work)

load "avalonia.ring"
avUse()

oWindow = avWindow("Binding",380,220)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oSlider = new Slider()
oSlider {
	Minimum = 0
	Maximum = 100
	Value = 40
}
oValue = new TextBlock()
oBar = new ProgressBar()
oBar {
	Minimum = 0
	Maximum = 100
	Height = 18
}
# the text and the bar read the property Value of the slider
oValueBinding = (new Binding).@New("Value")
oValueBinding.Source = oSlider
oValue.Bind([ :property = oValue.TextProperty, :binding = oValueBinding ])
oBarBinding = (new Binding).@New("Value")
oBarBinding.Source = oSlider
oBar.Bind([ :property = oBar.ValueProperty, :binding = oBarBinding ])
oPanel {
	Children.Add(oSlider)
	Children.Add(oValue)
	Children.Add(oBar)
}

avRun(oWindow)
