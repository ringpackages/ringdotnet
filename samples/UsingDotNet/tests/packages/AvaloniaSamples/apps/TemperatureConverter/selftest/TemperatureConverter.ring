# the checks of TemperatureConverter.ring: run with  ring TemperatureConverter.ring --selftest

func selfTest

	dnAssert("20 C in Fahrenheit",oFahrenheit.Value,68)
	dnAssert("20 C in Kelvin",oKelvin.Value,293.15)
	oFahrenheit.Value = 212
	dnAssert("212 F is 100 C",oCelsius.Value,100)
	dnAssert("212 F is 373.15 K",oKelvin.Value,373.15)
	dnAssert("water boils",oState.Text,"Water boils")
	oKelvin.Value = 273.15
	dnAssert("273.15 K is 0 C",fabs(oCelsius.Value) < 0.001,True)
	dnAssert("water freezes",oState.Text,"Water freezes")
	oSlider.Value = -40
	dnAssert("-40 C is -40 F",oFahrenheit.Value,-40)
	dnAssert("the conversion functions",toFahrenheit(37) + toCelsius(32),98.6)
