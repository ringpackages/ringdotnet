# the checks of MemoryGame.ring: run with  ring MemoryGame.ring --selftest

func selfTest

	dnAssert("sixteen cards",len(aCards),16)
	# every symbol is on two cards
	for cSymbol in aSymbols
		nCount = 0
		for cCard in aCards
			if cCard = cSymbol
				nCount++
			ok
		next
		dnAssert("two cards of " + cSymbol,nCount,2)
	next
	# the position of the two cards of the first symbol
	nFirst = find(aCards,aCards[1])
	nSecond = 0
	for nCard = 2 to 16
		if aCards[nCard] = aCards[1]
			nSecond = nCard
		ok
	next
	avClick(aButtons[1])
	dnAssert("a card is turned",aButtons[1].Content,aCards[1])
	avClick(aButtons[nSecond])
	dnAssert("a pair was found",nPairs,1)
	dnAssert("a pair is disabled",aButtons[1].IsEnabled,False)
	dnAssert("one move",nMoves,1)
	# two cards that do not match turn back when the next card is turned
	nOne = 0
	nTwo = 0
	for nCard = 1 to 16
		if aFound[nCard] = 0 and nOne = 0
			nOne = nCard
		but aFound[nCard] = 0 and nTwo = 0 and aCards[nCard] != aCards[nOne]
			nTwo = nCard
		ok
	next
	flip(nOne)
	flip(nTwo)
	dnAssert("a wrong pair stays open until the next card",aButtons[nOne].Content,aCards[nOne])
	nThree = 0
	for nCard = 1 to 16
		if aFound[nCard] = 0 and nCard != nOne and nCard != nTwo and nThree = 0
			nThree = nCard
		ok
	next
	flip(nThree)
	dnAssert("the wrong pair turned back",aButtons[nOne].Content,"?")
	dnAssert("two moves",nMoves,2)
	# a game that is won
	newGame()
	for nSymbol = 1 to 8
		aWhere = []
		for nCard = 1 to 16
			if aCards[nCard] = aSymbols[nSymbol]
				aWhere + nCard
			ok
		next
		flip(aWhere[1])
		flip(aWhere[2])
	next
	dnAssert("all pairs found",oInfo.Text,"You won in 8 moves!")
