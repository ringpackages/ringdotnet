# the checks of BinaryConverter.ring: run with  ring BinaryConverter.ring --selftest

func selfTest

	avPump()
	dnAssert("255 in binary",oBinary.Text,"11111111")
	dnAssert("255 in octal",oOctal.Text,"377")
	dnAssert("255 in hexadecimal",oHex.Text,"FF")
	dnAssert("the bits",oState.Text,"255 has 8 bits")
	oHex.Text = "1A3"
	avPump()
	dnAssert("hexadecimal 1A3 in decimal",oDecimal.Text,"419")
	dnAssert("hexadecimal 1A3 in binary",oBinary.Text,"110100011")
	oBinary.Text = "1010"
	avPump()
	dnAssert("binary 1010 in decimal",oDecimal.Text,"10")
	dnAssert("binary 1010 in octal",oOctal.Text,"12")
	oBinary.Text = "102"
	avPump()
	dnAssert("a digit that is not binary",oState.Text,"Not a base 2 number")
	dnAssert("the conversion functions",toBase(48879,16) + "," + fromBase("beef",16),"BEEF,48879")
	dnAssert("zero",toBase(0,2),"0")
