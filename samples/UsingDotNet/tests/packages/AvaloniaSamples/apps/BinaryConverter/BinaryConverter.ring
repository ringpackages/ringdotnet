# Number bases: a whole number in decimal, binary, octal and hexadecimal; type in one box and the others follow

load "../../avalonia.ring"
avUse()

lBusy = False

oWindow = avWindow("Number bases",400,330)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oDecimal = field(10)
oBinary = field(2)
oOctal = field(8)
oHex = field(16)
oState = avText("")
oPanel {
	Children.Add(avText("Decimal"))
	Children.Add(oDecimal)
	Children.Add(avText("Binary"))
	Children.Add(oBinary)
	Children.Add(avText("Octal"))
	Children.Add(oOctal)
	Children.Add(avText("Hexadecimal"))
	Children.Add(oHex)
	Children.Add(oState)
}
oDecimal.Text = "255"

avRun(oWindow)

# --------------------------------------------------------------------------

func field nBase

	oBox = new TextBox()
	oBox.setTextChangedEvent("typed(" + nBase + ")")
	return oBox

# the digits of a number in a base
func toBase nNumber, nBase

	if nNumber = 0
		return "0"
	ok
	cDigits = "0123456789ABCDEF"
	cText = ""
	while nNumber > 0
		cText = cDigits[nNumber % nBase + 1] + cText
		nNumber = floor(nNumber / nBase)
	end
	return cText

# the number of digits in a base, -1 when a character is not a digit of the base
func fromBase cText, nBase

	if cText = ""
		return -1
	ok
	cDigits = "0123456789ABCDEF"
	nNumber = 0
	for cChar in upper(cText)
		nDigit = substr(cDigits,cChar) - 1
		if nDigit < 0 or nDigit >= nBase
			return -1
		ok
		nNumber = nNumber * nBase + nDigit
	next
	return nNumber

func textOf oBox

	cText = oBox.Text
	if isstring(cText)
		return cText
	ok
	return ""

# a box was typed in: the others show the same number
func typed nBase

	if lBusy
		return
	ok
	switch nBase
	on 10
		cText = textOf(oDecimal)
	on 2
		cText = textOf(oBinary)
	on 8
		cText = textOf(oOctal)
	on 16
		cText = textOf(oHex)
	off
	nNumber = fromBase(cText,nBase)
	if nNumber < 0
		oState.Text = "Not a base " + nBase + " number"
		return
	ok
	lBusy = True
	if nBase != 10
		oDecimal.Text = "" + nNumber
	ok
	if nBase != 2
		oBinary.Text = toBase(nNumber,2)
	ok
	if nBase != 8
		oOctal.Text = toBase(nNumber,8)
	ok
	if nBase != 16
		oHex.Text = toBase(nNumber,16)
	ok
	lBusy = False
	oState.Text = "" + nNumber + " has " + len(toBase(nNumber,2)) + " bits"
