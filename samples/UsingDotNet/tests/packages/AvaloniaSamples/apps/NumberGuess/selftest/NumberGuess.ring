# the checks of NumberGuess.ring: run with  ring NumberGuess.ring --selftest

func selfTest

	dnAssert("the secret is from 1 to 100",nSecret >= 1 and nSecret <= 100,True)
	# a binary search finds the number in at most 7 guesses
	nLow = 1
	nHigh = 100
	while not lWon
		oGuess.Value = floor((nLow + nHigh) / 2)
		nTried = floor(oGuess.Value)
		guess()
		if nTried < nSecret
			nLow = nTried + 1
		but nTried > nSecret
			nHigh = nTried - 1
		ok
	end
	dnAssert("the number was found",lWon,True)
	dnAssert("in at most seven guesses",nGuesses <= 7,True)
	dnAssert("the history has every guess",oHistory.Items.Count,nGuesses)
	dnAssert("the text of the end",substr(oHint.Text,"You found " + nSecret) > 0,True)
	nBefore = nGuesses
	guess()
	dnAssert("no guess after the end",nGuesses,nBefore)
	newGame()
	dnAssert("a new game",oHistory.Items.Count,0)
