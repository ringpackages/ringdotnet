# the checks of Hangman.ring: run with  ring Hangman.ring --selftest

func selfTest

	startWord("RING")
	dnAssert("a hidden word",oWordText.Text,"_ _ _ _")
	guess("R")
	guess("N")
	dnAssert("letters are shown",oWordText.Text,"R _ N _")
	dnAssert("a guessed letter is disabled",aLetters[18].IsEnabled,False)
	guess("Z")
	dnAssert("a wrong letter",oStatus.Text,"Wrong guesses: 1 of 6")
	dnAssert("the first part shows",aParts[1].IsVisible,True)
	dnAssert("the second part is hidden",aParts[2].IsVisible,False)
	guess("Z")
	dnAssert("the same letter again counts once",nWrong,1)
	guess("I")
	guess("G")
	dnAssert("the word is won",oStatus.Text,"You won!")
	guess("A")
	dnAssert("no guess after the end",nWrong,1)
	# a lost game
	startWord("RING")
	for cLetter in ["A","B","C","D","E","F"]
		guess(cLetter)
	next
	dnAssert("the game is lost",oStatus.Text,"You lost: the word was RING")
	dnAssert("all the parts show",aParts[6].IsVisible,True)
	# a click on a letter
	startWord("RING")
	avClick(aLetters[9])
	dnAssert("a click on the letter I",oWordText.Text,"_ I _ _")
