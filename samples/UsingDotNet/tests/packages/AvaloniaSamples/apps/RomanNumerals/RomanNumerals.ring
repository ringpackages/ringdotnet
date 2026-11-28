# Roman numerals: a number from 1 to 3999 becomes a Roman numeral and a Roman numeral becomes a number, as you type

load "../../avalonia.ring"
avUse()

aValues = [1000,900,500,400,100,90,50,40,10,9,5,4,1]
aSymbols = ["M","CM","D","CD","C","XC","L","XL","X","IX","V","IV","I"]
lBusy = False

oWindow = avWindow("Roman numerals",380,260)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oNumber = new NumericUpDown()
oNumber {
	Minimum = 1
	Maximum = 3999
	Value = 2024
	setValueChangedEvent("numberChanged()")
}
oRoman = new TextBox()
oRoman.setTextChangedEvent("romanChanged()")
oState = avText("")
oPanel {
	Children.Add(avText("Number"))
	Children.Add(oNumber)
	Children.Add(avText("Roman numeral"))
	Children.Add(oRoman)
	Children.Add(oState)
}
numberChanged()

avRun(oWindow)

# --------------------------------------------------------------------------

func toRoman nNumber

	cText = ""
	for nPart = 1 to 13
		while nNumber >= aValues[nPart]
			cText += aSymbols[nPart]
			nNumber -= aValues[nPart]
		end
	next
	return cText

# the number of a Roman numeral, 0 when it is not a valid one (a numeral is valid when it is the numeral of its own number)
func fromRoman cText

	cText = upper(cText)
	nTotal = 0
	nPosition = 1
	nSize = len(cText)
	for nPart = 1 to 13
		while nPosition + len(aSymbols[nPart]) - 1 <= nSize and substr(cText,nPosition,len(aSymbols[nPart])) = aSymbols[nPart]
			nTotal += aValues[nPart]
			nPosition += len(aSymbols[nPart])
		end
	next
	if nPosition <= nSize or nTotal = 0 or toRoman(nTotal) != cText
		return 0
	ok
	return nTotal

func numberChanged

	if lBusy or not isobject(oState)
		return
	ok
	lBusy = True
	oRoman.Text = toRoman(floor(oNumber.Value))
	oState.Text = "Valid"
	lBusy = False

func romanChanged

	if lBusy
		return
	ok
	cText = oRoman.Text
	if not isstring(cText)
		return
	ok
	nValue = fromRoman(cText)
	if nValue > 0
		lBusy = True
		oNumber.Value = nValue
		lBusy = False
		oState.Text = "Valid: " + nValue
	else
		oState.Text = "Not a Roman numeral"
	ok
