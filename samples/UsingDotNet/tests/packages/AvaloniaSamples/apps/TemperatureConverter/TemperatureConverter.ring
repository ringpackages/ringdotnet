# Temperature converter: a value in one scale is shown in the other two (Celsius, Fahrenheit, Kelvin); a slider moves the Celsius value

load "../../avalonia.ring"
avUse()

lBusy = False

oWindow = avWindow("Temperature",380,300)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oCelsius = box("Celsius","celsiusChanged()")
oFahrenheit = box("Fahrenheit","fahrenheitChanged()")
oKelvin = box("Kelvin","kelvinChanged()")
oSlider = new Slider()
oSlider {
	Minimum = -100
	Maximum = 200
	Value = 20
	setValueChangedEvent("sliderMoved()")
}
oState = avText("")
oPanel {
	Children.Add(avText("Celsius"))
	Children.Add(oCelsius)
	Children.Add(avText("Fahrenheit"))
	Children.Add(oFahrenheit)
	Children.Add(avText("Kelvin"))
	Children.Add(oKelvin)
	Children.Add(oSlider)
	Children.Add(oState)
}
setCelsius(20)

avRun(oWindow)

# --------------------------------------------------------------------------

func box cName, cCode

	oBox = new NumericUpDown()
	oBox {
		Minimum = -1000
		Maximum = 10000
		Increment = 1
		FormatString = "0.##"
		setValueChangedEvent(cCode)
	}
	return oBox

func toFahrenheit nCelsius

	return nCelsius * 9 / 5 + 32

func toCelsius nFahrenheit

	return (nFahrenheit - 32) * 5 / 9

# all the scales follow a Celsius value (nothing runs again while they are set)
func setCelsius nCelsius

	if lBusy
		return
	ok
	lBusy = True
	oCelsius.Value = nCelsius
	oFahrenheit.Value = toFahrenheit(nCelsius)
	oKelvin.Value = nCelsius + 273.15
	oSlider.Value = nCelsius
	if nCelsius <= 0
		oState.Text = "Water freezes"
	but nCelsius >= 100
		oState.Text = "Water boils"
	else
		oState.Text = "Water is liquid"
	ok
	lBusy = False

func celsiusChanged

	setCelsius(oCelsius.Value)

func fahrenheitChanged

	if not lBusy
		setCelsius(toCelsius(oFahrenheit.Value))
	ok

func kelvinChanged

	if not lBusy
		setCelsius(oKelvin.Value - 273.15)
	ok

func sliderMoved

	if not lBusy
		setCelsius(oSlider.Value)
	ok
