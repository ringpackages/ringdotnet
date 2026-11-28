# the checks of PasswordGenerator.ring: run with  ring PasswordGenerator.ring --selftest

func selfTest

	dnAssert("the start length",len(oPassword.Text),14)
	dnAssert("the alphabet has letters, capitals and digits",len(alphabet()),62)
	oSymbolBox.IsChecked = True
	dnAssert("symbols are added",len(alphabet()),76)
	oUpperBox.IsChecked = False
	oDigitBox.IsChecked = False
	oSymbolBox.IsChecked = False
	oLength.Value = 8
	dnAssert("only lower case letters",len(alphabet()),26)
	dnAssert("the new length",len(oPassword.Text),8)
	for nChar = 1 to 8
		dnAssert("a lower case letter",substr(cLower,oPassword.Text[nChar]) > 0,True)
	next
	dnAssert("a short password with few characters is weak",oStrengthText.Text,"Weak")
	oUpperBox.IsChecked = True
	oDigitBox.IsChecked = True
	oSymbolBox.IsChecked = True
	oLength.Value = 30
	dnAssert("a long password with many characters is strong",oStrengthText.Text,"Strong")
	dnAssert("the bits of the strength",floor(strength(10,cLower + cUpper + cDigits)),59)
	dnAssert("two passwords are different",makePassword(20,alphabet()) != makePassword(20,alphabet()),True)
