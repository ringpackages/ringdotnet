# the checks of DiceRoller.ring: run with  ring DiceRoller.ring --selftest

func selfTest

	dnAssert("two dice at first",oTable.Children.Count,2)
	oCount.Value = 5
	roll()
	dnAssert("five dice",oTable.Children.Count,5)
	nSum = 0
	for nValue in aDice
		nSum += nValue
		dnAssert("a die is from 1 to 6",nValue >= 1 and nValue <= 6,True)
	next
	dnAssert("the sum is shown",oSum.Text,"Sum: " + nSum)
	dnAssert("the rolls are counted",oRolled.Text,"Rolls: 2")
	# a die shows as many dots as its value
	for nValue = 1 to 6
		oDie = dieView(nValue)
		dnAssert("the dots of " + nValue,oDie.Child.Children.Count,nValue)
	next
	oCount.Value = 1
	roll()
	dnAssert("one die",oTable.Children.Count,1)
