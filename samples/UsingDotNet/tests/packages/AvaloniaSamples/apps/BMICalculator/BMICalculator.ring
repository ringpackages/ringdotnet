# Body mass index: the weight in kilograms and the height in centimeters give the index and its class

load "../../avalonia.ring"
avUse()

oWindow = avWindow("BMI calculator",360,300)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oWeight = numberBox(70,20,300)
oHeight = numberBox(175,100,250)
oIndex = avText("")
oIndex.FontSize = 26
oClass = avText("")
oBar = new ProgressBar()
oBar {
	Minimum = 10
	Maximum = 40
	Height = 14
}
oPanel {
	Children.Add(avText("Weight (kg)"))
	Children.Add(oWeight)
	Children.Add(avText("Height (cm)"))
	Children.Add(oHeight)
	Children.Add(oIndex)
	Children.Add(oClass)
	Children.Add(oBar)
}
calculate()

avRun(oWindow)

# --------------------------------------------------------------------------

func numberBox nValue, nMinimum, nMaximum

	oBox = new NumericUpDown()
	oBox {
		Minimum = nMinimum
		Maximum = nMaximum
		Value = nValue
		setValueChangedEvent("calculate()")
	}
	return oBox

# the index: the weight divided by the square of the height in meters
func bmi nKilograms, nCentimeters

	nMeters = nCentimeters / 100
	return nKilograms / (nMeters * nMeters)

func classOf nIndex

	if nIndex < 18.5
		return "Underweight"
	but nIndex < 25
		return "Normal weight"
	but nIndex < 30
		return "Overweight"
	ok
	return "Obese"

func calculate

	if not isobject(oBar)
		return
	ok
	nIndex = bmi(oWeight.Value,oHeight.Value)
	oIndex.Text = "BMI " + (floor(nIndex * 10 + 0.5) / 10)
	oClass.Text = classOf(nIndex)
	oBar.Value = nIndex
