# A bank account: deposits and withdrawals with a history; a withdrawal of more than the balance is refused; the history can be filtered

load "../../avalonia.ring"
avUse()

nBalance = 100
aHistory = [["Opening",100]]          # [description, amount]: a deposit is positive, a withdrawal negative

oWindow = avWindow("Bank account",440,460)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oBalance = avText("")
oBalance.FontSize = 26
oAmount = new NumericUpDown()
oAmount {
	Minimum = 0.01
	Maximum = 1000000
	Increment = 10
	Value = 50
}
oMessage = avText("")
oFilter = new ComboBox()
for cKind in ["All","Deposits","Withdrawals"]
	oFilter.Items.Add(cKind)
next
oFilter.SelectedIndex = 0
oFilter.setSelectionChangedEvent("showHistory()")
oList = new ListBox()
oList.Height = 150
oRow = avRow(8)
oRow {
	Children.Add(avButton("Deposit","deposit()"))
	Children.Add(avButton("Withdraw","withdraw()"))
}
oPanel {
	Children.Add(oBalance)
	Children.Add(avText("Amount"))
	Children.Add(oAmount)
	Children.Add(oRow)
	Children.Add(oMessage)
	Children.Add(oFilter)
	Children.Add(oList)
}
showHistory()

avRun(oWindow)

# --------------------------------------------------------------------------

# a number with two decimals
func money nValue

	nCents = floor(fabs(nValue) * 100 + 0.5)
	nRest = nCents % 100
	cRest = "" + nRest
	if nRest < 10
		cRest = "0" + nRest
	ok
	cSign = ""
	if nValue < 0
		cSign = "-"
	ok
	return cSign + floor(nCents / 100) + "." + cRest

func deposit

	nAmount = oAmount.Value
	if nAmount <= 0
		return
	ok
	nBalance += nAmount
	aHistory + ["Deposit",nAmount]
	oMessage.Text = "Deposited " + money(nAmount)
	showHistory()

func withdraw

	nAmount = oAmount.Value
	if nAmount > nBalance
		oMessage.Text = "Refused: the balance is only " + money(nBalance)
		return
	ok
	nBalance -= nAmount
	aHistory + ["Withdrawal",-nAmount]
	oMessage.Text = "Withdrew " + money(nAmount)
	showHistory()

func showHistory

	if not isobject(oList)
		return
	ok
	oBalance.Text = "Balance: " + money(nBalance)
	oList.Items.Clear()
	cFilter = "All"
	if oFilter.SelectedIndex >= 0
		cFilter = "" + oFilter.SelectedItem
	ok
	for aEntry in aHistory
		if cFilter = "All" or (cFilter = "Deposits" and aEntry[2] > 0) or (cFilter = "Withdrawals" and aEntry[2] < 0)
			oList.Items.Add(aEntry[1] + ": " + money(aEntry[2]))
		ok
	next
