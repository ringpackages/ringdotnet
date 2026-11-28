# the checks of WordCounter.ring: run with  ring WordCounter.ring --selftest

func selfTest

	dnAssert("an empty text",oStats.Text,"0 characters, 0 words, 0 lines, 0 sentences")
	oBox.Text = "The cat sat on the mat. The cat ran!" + nl + "Is the cat home?"
	avPump()
	dnAssert("the statistics",oStats.Text,"53 characters, 13 words, 2 lines, 3 sentences")
	dnAssert("the most used word",oTop.Items.toList()[1],"the: 4")
	dnAssert("the second most used word",oTop.Items.toList()[2],"cat: 3")
	dnAssert("the words of a text",len(wordsOf("one, two; three")),3)
	dnAssert("a word with an apostrophe",wordsOf("don't stop")[1],"don't")
	dnAssert("sentences",sentencesOf("One. Two? Three! four"),3)
	dnAssert("a number is not a sentence mark",sentencesOf("Pi is 3.14"),0)
	oBox.Text = ""
	avPump()
	dnAssert("the text is cleared",oTop.Items.Count,0)
