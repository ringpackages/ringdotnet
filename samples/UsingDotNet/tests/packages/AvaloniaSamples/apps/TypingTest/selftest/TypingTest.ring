# the checks of TypingTest.ring: run with  ring TypingTest.ring --selftest

func selfTest

	dnAssert("the first sentence",oTarget.Text,"The quick brown fox jumps over the lazy dog")
	dnAssert("the characters that are right",rightChars("The quick brown"),15)
	dnAssert("the first mistake",rightChars("The quack"),6)
	dnAssert("the words a minute",wordsPerMinute(50,60),10)
	dnAssert("the words a minute of 0 seconds",wordsPerMinute(50,0),0)
	oInput.Text = "The qu"
	avPump()
	dnAssert("progress",oStatus.Text,"6 of 43 characters")
	oInput.Text = "The qa"
	avPump()
	dnAssert("a mistake is shown",oStatus.Text,"A mistake at character 6")
	dnAssert("the text turns red",oTarget.Foreground.Color.R,199)
	oInput.Text = cTarget
	avPump()
	dnAssert("the sentence is finished",lDone,True)
	dnAssert("the text of the end",substr(oStatus.Text,"Done!") > 0,True)
	nextSentence()
	dnAssert("the next sentence",oTarget.Text,"Ring makes small programs that do a lot")
	dnAssert("the box is empty",isstring(oInput.Text) and oInput.Text != "",False)
