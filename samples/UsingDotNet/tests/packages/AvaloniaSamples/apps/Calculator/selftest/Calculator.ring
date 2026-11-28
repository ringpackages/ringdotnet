# the checks of Calculator.ring: run with  ring Calculator.ring --selftest

func selfTest

	dnAssert("the display starts with zero",oScreen.Text,"0")
	keys(["1","2","+","3","4","="])
	dnAssert("12 + 34",oScreen.Text,"46")
	keys(["C","9","*","8","="])
	dnAssert("9 * 8",oScreen.Text,"72")
	keys(["C","1","0","/","4","="])
	dnAssert("10 / 4",oScreen.Text,"2.5")
	keys(["C","5","-","8","="])
	dnAssert("5 - 8",oScreen.Text,"-3")
	keys(["C","7","/","0","="])
	dnAssert("a division by zero",oScreen.Text,"Error")
	keys(["C","2","+","3","*","4","="])
	dnAssert("an operation after another (2 + 3) * 4",oScreen.Text,"20")
	keys(["C","1",".","5","+","2",".","2","5","="])
	dnAssert("decimals",oScreen.Text,"3.75")
	keys(["C","5","+/-"])
	dnAssert("the sign changes",oScreen.Text,"-5")
	keys(["C","5","0","%"])
	dnAssert("a percent",oScreen.Text,"0.5")
	# a real click on a button of the grid
	oFirst = oGrid.Children.toList()[2]
	dnAssert("a button of the grid is a button",oFirst.Content,"C")
	keys(["C","7"])
	oSeven = findButton("8")
	oSeven.RaiseEvent((new RoutedEventArgs).@New([ :routedEvent = oSeven.ClickEvent ]))
	dnAssert("a click on the button 8 types 8 after 7",oScreen.Text,"78")
	dnAssert("the grid has 19 keys and a screen",oGrid.Children.Count,20)

func keys aKeys

	for cKey in aKeys
		press(cKey)
	next

func findButton cText

	for oChild in oGrid.Children.toList()
		if isattribute(oChild,"Content") and oChild.Content = cText
			return oChild
		ok
	next
