# Loan calculator: the amount, the yearly rate and the years give the monthly payment, the total and the interest; a table of the first months

load "../../avalonia.ring"
avUse()

oWindow = avWindow("Loan calculator",440,460)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oAmount = box(200000,1000,10000000,1000)
oRate = box(5,0,30,0.25)
oYears = box(20,1,40,1)
oPayment = avText("")
oPayment.FontSize = 22
oTotal = avText("")
oInterest = avText("")
oTable = new ListBox()
oTable.Height = 150
oPanel {
	Children.Add(avText("Amount"))
	Children.Add(oAmount)
	Children.Add(avText("Yearly rate in percent"))
	Children.Add(oRate)
	Children.Add(avText("Years"))
	Children.Add(oYears)
	Children.Add(oPayment)
	Children.Add(oTotal)
	Children.Add(oInterest)
	Children.Add(oTable)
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

	return "" + (floor(nValue * 100 + 0.5) / 100)

# the monthly payment of a loan with a fixed rate
func monthlyPayment nAmount, nYearlyRate, nYears

	nMonths = nYears * 12
	if nYearlyRate = 0
		return nAmount / nMonths
	ok
	nMonthly = nYearlyRate / 100 / 12
	return nAmount * nMonthly / (1 - pow(1 + nMonthly,-nMonths))

func calculate

	if not isobject(oTable)
		return
	ok
	nPayment = monthlyPayment(oAmount.Value,oRate.Value,oYears.Value)
	nMonths = oYears.Value * 12
	oPayment.Text = "Payment: " + money(nPayment) + " a month"
	oTotal.Text = "Total paid: " + money(nPayment * nMonths)
	oInterest.Text = "Interest: " + money(nPayment * nMonths - oAmount.Value)
	oTable.Items.Clear()
	nBalance = oAmount.Value
	nMonthly = oRate.Value / 100 / 12
	for nMonth = 1 to 12
		nInterestPart = nBalance * nMonthly
		nBalance = nBalance - (nPayment - nInterestPart)
		oTable.Items.Add("Month " + nMonth + ": interest " + money(nInterestPart) + ", balance " + money(nBalance))
	next
