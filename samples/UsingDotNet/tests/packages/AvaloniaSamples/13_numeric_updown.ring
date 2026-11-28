# Number boxes (NumericUpDown): a quantity and a price give a total; the ValueChanged event runs when a value changes

load "avalonia.ring"
avUse()

oWindow = avWindow("Order",360,230)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oQuantity = numberBox(1,1,99,1)
oPrice = numberBox(9.5,0,1000,0.5)
oTotal = avText("")
oTotal.FontSize = 20
oPanel {
	Children.Add(avText("Quantity"))
	Children.Add(oQuantity)
	Children.Add(avText("Price"))
	Children.Add(oPrice)
	Children.Add(oTotal)
}
showTotal()

avRun(oWindow)

# --------------------------------------------------------------------------

# a number box with a start value, a range and a step
func numberBox nValue, nMinimum, nMaximum, nStep

	oBox = new NumericUpDown()
	oBox {
		Minimum = nMinimum
		Maximum = nMaximum
		Increment = nStep
		Value = nValue
		setValueChangedEvent("showTotal()")
	}
	return oBox

func showTotal

	oTotal.Text = "Total: " + (oQuantity.Value * oPrice.Value)
