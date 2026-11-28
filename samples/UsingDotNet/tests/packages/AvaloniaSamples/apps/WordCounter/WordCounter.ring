# Word counter: type or paste a text; the characters, words, lines, sentences and the most used words are updated as you type

load "../../avalonia.ring"
avUse()

oWindow = avWindow("Word counter",520,460)
oDock = new DockPanel()
oDock.Margin = avThickness(12)
oWindow.Content = oDock
oStats = avText("")
oStats.Margin = avMargin(0,8,0,0)
oDock.SetDock(oStats,"Bottom")
oTop = new ListBox()
oTop.Height = 100
oTop.Margin = avMargin(0,8,0,0)
oDock.SetDock(oTop,"Bottom")
oBox = new TextBox()
oBox {
	AcceptsReturn = True
	TextWrapping = "Wrap"
	Watermark = "Type or paste a text here"
	setTextChangedEvent("update()")
}
oDock {
	Children.Add(oStats)
	Children.Add(oTop)
	Children.Add(oBox)
}
update()

avRun(oWindow)

# --------------------------------------------------------------------------

func textOf

	cText = oBox.Text
	if isstring(cText)
		return cText
	ok
	return ""

# the words of a text in lower case (letters and digits and ' make a word)
func wordsOf cText

	aWords = []
	cWord = ""
	for cChar in lower(cText)
		if isalpha(cChar) or isdigit(cChar) or cChar = "'"
			cWord += cChar
		else
			if cWord != ""
				aWords + cWord
				cWord = ""
			ok
		ok
	next
	if cWord != ""
		aWords + cWord
	ok
	return aWords

# the number of sentences: the marks . ! ? that end a text or are followed by a space
func sentencesOf cText

	nSentences = 0
	nSize = len(cText)
	for nChar = 1 to nSize
		if cText[nChar] = "." or cText[nChar] = "!" or cText[nChar] = "?"
			if nChar = nSize or cText[nChar + 1] = " " or cText[nChar + 1] = nl
				nSentences++
			ok
		ok
	next
	return nSentences

# the most used words: [[word, count], ...] with the most used first (words of more than two letters)
func topWords aWords

	aCounts = []
	aIndex = []
	for cWord in aWords
		if len(cWord) > 2
			nAt = find(aIndex,cWord)
			if nAt = 0
				aIndex + cWord
				aCounts + [cWord,1]
			else
				aCounts[nAt][2]++
			ok
		ok
	next
	return sort(aCounts,2)

func update

	if not isobject(oTop)
		return
	ok
	cText = textOf()
	aWords = wordsOf(cText)
	nLines = 0
	if cText != ""
		nLines = len(str2list(cText))
	ok
	oStats.Text = "" + len(cText) + " characters, " + len(aWords) + " words, " + nLines + " lines, " + sentencesOf(cText) + " sentences"
	oTop.Items.Clear()
	aTop = topWords(aWords)
	nTop = len(aTop)
	for nWord = nTop to max(1,nTop - 4) step -1
		oTop.Items.Add(aTop[nWord][1] + ": " + aTop[nWord][2])
	next
