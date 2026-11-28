# Expense tracker: add expenses with a category; the total, the total of each category and a bar for each category are shown

load "../../avalonia.ring"
avUse()

aCategories = ["Food","Transport","Home","Fun","Other"]
aExpenses = []          # [description, category number, amount]

oWindow = avWindow("Expense tracker",500,540)
oPanel = avStack(8,14)
oWindow.Content = oPanel
oDescription = new TextBox()
oDescription.Watermark = "What was it?"
oAmount = new NumericUpDown()
oAmount {
	Minimum = 0.01
	Maximum = 1000000
	Increment = 1
	Value = 10
}
oCategory = new ComboBox()
for cName in aCategories
	oCategory.Items.Add(cName)
next
oCategory.SelectedIndex = 0
oMessage = avText("")
oList = new ListBox()
oList.Height = 120
oTotal = avText("")
oTotal.FontSize = 20
oBars = avStack(4,0)
aBars = []
aTexts = []
for nCategory = 1 to len(aCategories)
	oRow = new DockPanel()
	oLabel = avText("")
	oLabel.Width = 190
	oBar = new ProgressBar()
	oBar {
		Minimum = 0
		Maximum = 100
		Height = 14
	}
	oRow.SetDock(oLabel,"Left")
	oRow.Children.Add(oLabel)
	oRow.Children.Add(oBar)
	aTexts + oLabel
	aBars + oBar
	oBars.Children.Add(oRow)
next
oRowAdd = avRow(6)
oRowAdd {
	Children.Add(oAmount)
	Children.Add(oCategory)
	Children.Add(avButton("Add","addExpense()"))
	Children.Add(avButton("Remove last","removeLast()"))
}
oPanel {
	Children.Add(oDescription)
	Children.Add(oRowAdd)
	Children.Add(oMessage)
	Children.Add(oList)
	Children.Add(oTotal)
	Children.Add(oBars)
}
showAll()

avRun(oWindow)

# --------------------------------------------------------------------------

func money nValue

	nCents = floor(nValue * 100 + 0.5)
	nRest = nCents % 100
	cRest = "" + nRest
	if nRest < 10
		cRest = "0" + nRest
	ok
	return "" + floor(nCents / 100) + "." + cRest

func totalOf nCategory

	nSum = 0
	for aExpense in aExpenses
		if nCategory = 0 or aExpense[2] = nCategory
			nSum += aExpense[3]
		ok
	next
	return nSum

func addExpense

	cText = oDescription.Text
	if not isstring(cText) or trim(cText) = ""
		oMessage.Text = "Say what it was"
		return
	ok
	aExpenses + [trim(cText),oCategory.SelectedIndex + 1,oAmount.Value]
	oDescription.Text = ""
	oMessage.Text = "Added " + trim(cText)
	showAll()

func removeLast

	if len(aExpenses) > 0
		del(aExpenses,len(aExpenses))
		oMessage.Text = "Removed the last expense"
		showAll()
	ok

func showAll

	oList.Items.Clear()
	for aExpense in aExpenses
		oList.Items.Add(aExpense[1] + " (" + aCategories[aExpense[2]] + "): " + money(aExpense[3]))
	next
	nAll = totalOf(0)
	oTotal.Text = "Total: " + money(nAll)
	for nCategory = 1 to len(aCategories)
		nSum = totalOf(nCategory)
		aTexts[nCategory].Text = aCategories[nCategory] + ": " + money(nSum)
		if nAll > 0
			aBars[nCategory].Value = nSum * 100 / nAll
		else
			aBars[nCategory].Value = 0
		ok
	next
