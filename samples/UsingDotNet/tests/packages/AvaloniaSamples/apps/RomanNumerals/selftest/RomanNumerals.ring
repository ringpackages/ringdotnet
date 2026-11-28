# the checks of RomanNumerals.ring: run with  ring RomanNumerals.ring --selftest

func selfTest

	dnAssert("2024",oRoman.Text,"MMXXIV")
	dnAssert("4",toRoman(4),"IV")
	dnAssert("9",toRoman(9),"IX")
	dnAssert("1994",toRoman(1994),"MCMXCIV")
	dnAssert("3999",toRoman(3999),"MMMCMXCIX")
	dnAssert("back to a number",fromRoman("MCMXCIV"),1994)
	dnAssert("a lower case numeral",fromRoman("xiv"),14)
	dnAssert("IIII is not valid",fromRoman("IIII"),0)
	dnAssert("a word is not valid",fromRoman("HELLO"),0)
	oNumber.Value = 49
	dnAssert("the text follows the number",oRoman.Text,"XLIX")
	oRoman.Text = "CDXLIV"
	avPump()
	dnAssert("the number follows the text",oNumber.Value,444)
	oRoman.Text = "IC"
	avPump()
	dnAssert("an invalid numeral",oState.Text,"Not a Roman numeral")
	# every number from 1 to 3999 goes there and back
	nBad = 0
	for nNumber = 1 to 3999
		if fromRoman(toRoman(nNumber)) != nNumber
			nBad++
		ok
	next
	dnAssert("every number goes there and back",nBad,0)
