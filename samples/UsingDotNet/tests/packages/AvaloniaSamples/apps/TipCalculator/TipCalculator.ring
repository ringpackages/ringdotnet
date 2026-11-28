# Tip calculator: the bill, the tip in percent and the people give the tip, the total and what each person pays

load "../../avalonia.ring"
avUse()

oWindow = avWindow("Tip calculator",360,380)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oBill = box(80,0,100000,1)
oPercent = new Slider()
oPercent {
	Minimum = 0
	Maximum = 30
	Value = 15
	setValueChangedEvent("calculate()")
}
oPercentText = avText("")
oPeople = box(2,1,50,1)
oTip = avText("")
oTotal = avText("")
oEach = avText("")
oEach.FontSize = 22
oPanel {
	Children.Add(avText("Bill"))
	Children.Add(oBill)
	Children.Add(oPercentText)
	Children.Add(oPercent)
	Children.Add(avText("People"))
	Children.Add(oPeople)
	Children.Add(oTip)
	Children.Add(oTotal)
	Children.Add(oEach)
}
calculate()

avRun(oWindow)

# --------------------------------------------------------------------------

func box nValue, nMinimum, nMaximum, nStep

	oBox = new NumericUpDown()
	oBox {
		Minimum = nMinimum
		Maximum = nMaximum
		Increment = nStep
		Value = nValue
		setValueChangedEvent("calculate()")
	}
	return oBox

# a number with two decimals
func money nValue

	nCents = floor(nValue * 100 + 0.5)
	nRest = nCents % 100
	cRest = "" + nRest
	if nRest < 10
		cRest = "0" + nRest
	ok
	return "" + floor(nCents / 100) + "." + cRest

func tipOf nBill, nPercent

	return nBill * nPercent / 100

func calculate

	if not isobject(oEach)
		return
	ok
	nPercent = floor(oPercent.Value)
	nTip = tipOf(oBill.Value,nPercent)
	nTotal = oBill.Value + nTip
	oPercentText.Text = "Tip: " + nPercent + " %"
	oTip.Text = "Tip: " + money(nTip)
	oTotal.Text = "Total: " + money(nTotal)
	oEach.Text = "Each pays: " + money(nTotal / oPeople.Value)
