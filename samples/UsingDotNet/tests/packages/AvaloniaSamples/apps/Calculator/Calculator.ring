# A calculator: a display and a grid of buttons; each button calls press() with its key

load "../../avalonia.ring"
avUse()

cDisplay = "0"
nLeft = 0
cOperator = ""
lNew = True          # the next digit starts a new number

oWindow = avWindow("Calculator",300,420)
oGrid = new Grid()
oGrid.Margin = avThickness(8)
oGrid.RowDefinitions = (new RowDefinitions).Parse("80,*,*,*,*,*")
oGrid.ColumnDefinitions = (new ColumnDefinitions).Parse("*,*,*,*")
oWindow.Content = oGrid

oScreen = new TextBlock()
oScreen {
	Text = "0"
	FontSize = 36
	HorizontalAlignment = "Right"
	VerticalAlignment = "Center"
	Margin = avThickness(8)
}
oGrid.SetColumnSpan(oScreen,4)
oGrid.Children.Add(oScreen)

aKeys = [
	["C","+/-","%","/"],
	["7","8","9","*"],
	["4","5","6","-"],
	["1","2","3","+"],
	["0",".","=",""]
]
nRows = len(aKeys)
for nRow = 1 to nRows
	for nColumn = 1 to 4
		cKey = aKeys[nRow][nColumn]
		if cKey != ""
			oKey = avButton(cKey,'press("' + cKey + '")')
			oKey.HorizontalAlignment = "Stretch"
			oKey.VerticalAlignment = "Stretch"
			oKey.HorizontalContentAlignment = "Center"
			oKey.VerticalContentAlignment = "Center"
			oKey.FontSize = 20
			oKey.Margin = avThickness(3)
			oGrid.SetRow(oKey,nRow)
			oGrid.SetColumn(oKey,nColumn - 1)
			oGrid.Children.Add(oKey)
		ok
	next
next

avRun(oWindow)

# --------------------------------------------------------------------------

# a key of the calculator
func press cKey

	if isdigit(cKey)
		if lNew or cDisplay = "0"
			cDisplay = cKey
		else
			cDisplay += cKey
		ok
		lNew = False
	but cKey = "."
		if lNew
			cDisplay = "0."
			lNew = False
		but substr(cDisplay,".") = 0
			cDisplay += "."
		ok
	but cKey = "C"
		cDisplay = "0"
		nLeft = 0
		cOperator = ""
		lNew = True
	but cKey = "+/-"
		if left(cDisplay,1) = "-"
			cDisplay = substr(cDisplay,2)
		but cDisplay != "0"
			cDisplay = "-" + cDisplay
		ok
	but cKey = "%"
		cDisplay = shown(number(cDisplay) / 100)
		lNew = True
	but cKey = "="
		calculate()
		cOperator = ""
		lNew = True
	else
		# + - * /
		if cOperator != "" and not lNew
			calculate()
		ok
		nLeft = number(cDisplay)
		cOperator = cKey
		lNew = True
	ok
	oScreen.Text = cDisplay

# the pending operation: nLeft cOperator the display
func calculate

	if cOperator = ""
		return
	ok
	nRight = number(cDisplay)
	switch cOperator
	on "+"
		nResult = nLeft + nRight
	on "-"
		nResult = nLeft - nRight
	on "*"
		nResult = nLeft * nRight
	on "/"
		if nRight = 0
			cDisplay = "Error"
			cOperator = ""
			return
		ok
		nResult = nLeft / nRight
	off
	cDisplay = shown(nResult)
	nLeft = nResult

# a number as text: whole numbers without decimals, the others with up to 10 decimals and no zeros at the end
func shown nValue

	if nValue = floor(nValue)
		return "" + floor(nValue)
	ok
	decimals(10)
	cText = "" + nValue
	decimals(2)
	while right(cText,1) = "0"
		cText = left(cText,len(cText) - 1)
	end
	if right(cText,1) = "."
		cText = left(cText,len(cText) - 1)
	ok
	return cText
