# Password generator: the length and the kinds of characters; the strength is shown with a bar

load "../../avalonia.ring"
avUse()

cLower = "abcdefghijklmnopqrstuvwxyz"
cUpper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
cDigits = "0123456789"
cSymbols = "!@#$%^&*()-_=+"

oWindow = avWindow("Password generator",420,360)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oLength = new Slider()
oLength {
	Minimum = 4
	Maximum = 40
	Value = 14
	setValueChangedEvent("generate()")
}
oLengthText = avText("")
oUpperBox = option("Capital letters",True)
oDigitBox = option("Digits",True)
oSymbolBox = option("Symbols",False)
oPassword = new TextBox()
oPassword.IsReadOnly = True
oPassword.FontFamily = "Consolas, Courier New, monospace"
oStrength = new ProgressBar()
oStrength {
	Minimum = 0
	Maximum = 100
	Height = 12
}
oStrengthText = avText("")
oPanel {
	Children.Add(oLengthText)
	Children.Add(oLength)
	Children.Add(oUpperBox)
	Children.Add(oDigitBox)
	Children.Add(oSymbolBox)
	Children.Add(oPassword)
	Children.Add(oStrength)
	Children.Add(oStrengthText)
	Children.Add(avButton("Generate","generate()"))
}
generate()

avRun(oWindow)

# --------------------------------------------------------------------------

func option cText, lChecked

	oBox = new CheckBox()
	oBox {
		Content = cText
		IsChecked = lChecked
		setIsCheckedChangedEvent("generate()")
	}
	return oBox

# the characters that a password can have with the options that are checked
func alphabet

	cChars = cLower
	if oUpperBox.IsChecked
		cChars += cUpper
	ok
	if oDigitBox.IsChecked
		cChars += cDigits
	ok
	if oSymbolBox.IsChecked
		cChars += cSymbols
	ok
	return cChars

# a password of a length from an alphabet
func makePassword nLength, cChars

	cText = ""
	for nChar = 1 to nLength
		cText += cChars[random(len(cChars) - 1) + 1]
	next
	return cText

# the strength in bits: the length times the bits of one character
func strength nLength, cChars

	return nLength * log(len(cChars)) / log(2)

func generate

	if not isobject(oStrengthText)
		return
	ok
	nLength = floor(oLength.Value)
	cChars = alphabet()
	oLengthText.Text = "Length: " + nLength
	oPassword.Text = makePassword(nLength,cChars)
	nBits = strength(nLength,cChars)
	oStrength.Value = min(100,nBits)
	if nBits < 40
		oStrengthText.Text = "Weak"
	but nBits < 70
		oStrengthText.Text = "Fair"
	else
		oStrengthText.Text = "Strong"
	ok
