# the checks of FlashCards.ring: run with  ring FlashCards.ring --selftest

func selfTest

	dnAssert("the first question",oText.Text,aCards[1][1])
	dnAssert("the status",oStatus.Text,"Known: 0 of 6   Cards left: 6")
	avClick(oFlip)
	dnAssert("the answer",oText.Text,"return")
	avClick(oFlip)
	dnAssert("the question again",oText.Text,aCards[1][1])
	avClick(oReview)
	dnAssert("the second question",oText.Text,aCards[2][1])
	dnAssert("the reviewed card is at the end of the pile",aPile[6],1)
	avClick(oKnown)
	dnAssert("a known card leaves the pile",len(aPile),5)
	dnAssert("the count of known cards",nKnown,1)
	dnAssert("the third question",oText.Text,aCards[3][1])
	for nCard = 1 to 5
		avClick(oKnown)
	next
	dnAssert("all cards are known",oText.Text,"All cards are known!")
	dnAssert("the buttons are disabled",oFlip.IsEnabled,False)
	dnAssert("the status",oStatus.Text,"Known: 6 of 6")
	restart()
	dnAssert("start again",oStatus.Text,"Known: 0 of 6   Cards left: 6")
	dnAssert("the buttons work again",oKnown.IsEnabled,True)
