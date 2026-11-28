# A thermometer: a slider sets the temperature; a tube is filled (a rectangle that grows) and its color goes from blue to red; the state is named

load "../../avalonia.ring"
avUse()

nTubeHeight = 200

oWindow = avWindow("Thermometer",340,380)
oPanel = avRow(24)
oPanel.Margin = avThickness(20)
oWindow.Content = oPanel
oTube = new Canvas()
oTube {
	Width = 40
	Height = nTubeHeight
	Background = avBrush("#EEEEEE")
}
oFill = new Rectangle()
oFill.Width = 40
oTube.Children.Add(oFill)
oRight = avStack(10,0)
oSlider = new Slider()
oSlider {
	Minimum = -20
	Maximum = 50
	Value = 20
	Width = 200
	setValueChangedEvent("update()")
}
oDegrees = avText("")
oDegrees.FontSize = 30
oState = avText("")
oFahrenheit = avText("")
oRight {
	Children.Add(oDegrees)
	Children.Add(oState)
	Children.Add(oFahrenheit)
	Children.Add(oSlider)
}
oPanel {
	Children.Add(oTube)
	Children.Add(oRight)
}
update()

avRun(oWindow)

# --------------------------------------------------------------------------

# the color: blue when it is cold, green when it is mild, red when it is hot
func colorOf nCelsius

	if nCelsius < 5
		return "#2E86AB"
	but nCelsius < 18
		return "#2A9D8F"
	but nCelsius < 28
		return "#E9C46A"
	but nCelsius < 38
		return "#F4A261"
	ok
	return "#C73E1D"

func stateOf nCelsius

	if nCelsius < 5
		return "Cold"
	but nCelsius < 18
		return "Cool"
	but nCelsius < 28
		return "Comfortable"
	but nCelsius < 38
		return "Warm"
	ok
	return "Hot"

# the height of the fill for a temperature
func fillHeight nCelsius

	return (nCelsius + 20) / 70 * nTubeHeight

func update

	if not isobject(oFahrenheit)
		return
	ok
	nCelsius = floor(oSlider.Value)
	oDegrees.Text = "" + nCelsius + " C"
	oState.Text = stateOf(nCelsius)
	oFahrenheit.Text = "" + (nCelsius * 9 / 5 + 32) + " F"
	oFill.Height = fillHeight(nCelsius)
	oFill.Fill = avBrush(colorOf(nCelsius))
	oTube.SetTop(oFill,nTubeHeight - oFill.Height)
