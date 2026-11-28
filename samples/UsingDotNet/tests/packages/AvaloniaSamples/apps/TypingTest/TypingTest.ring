# Typing test: a sentence to type; the text turns red at the first mistake; the time and the speed in words a minute are shown when it is finished

load "../../avalonia.ring"
avUse()

dnImport("System.Diagnostics")
aSentences = [
	"The quick brown fox jumps over the lazy dog",
	"Ring makes small programs that do a lot",
	"A window is a few lines of code with objects",
	"Practice makes the fingers fast and the mind calm"
]
cTarget = ""
nSentence = 0
oWatch = new Stopwatch()
lDone = False

oWindow = avWindow("Typing test",520,320)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oTarget = avText("")
oTarget.FontSize = 20
oTarget.TextWrapping = "Wrap"
oInput = new TextBox()
oInput.setTextChangedEvent("typed()")
oStatus = avText("")
oStatus.FontSize = 16
oPanel {
	Children.Add(oTarget)
	Children.Add(oInput)
	Children.Add(oStatus)
	Children.Add(avButton("Next sentence","nextSentence()"))
}
nextSentence()

avRun(oWindow)

# --------------------------------------------------------------------------

func nextSentence

	nSentence++
	if nSentence > len(aSentences)
		nSentence = 1
	ok
	cTarget = aSentences[nSentence]
	oTarget.Text = cTarget
	oTarget.Foreground = avBrush("#222222")
	oInput.Text = ""
	oStatus.Text = "Start typing"
	oWatch.Reset()
	lDone = False

# the number of characters of the text that are right from the start
func rightChars cText

	nRight = 0
	for nChar = 1 to min(len(cText),len(cTarget))
		if cText[nChar] = cTarget[nChar]
			nRight++
		else
			exit
		ok
	next
	return nRight

# the words a minute: five characters make a word
func wordsPerMinute nCharacters, nSeconds

	if nSeconds <= 0
		return 0
	ok
	return floor(nCharacters / 5 / (nSeconds / 60))

func typed

	if lDone or not isobject(oStatus)
		return
	ok
	cText = oInput.Text
	if not isstring(cText) or cText = ""
		return
	ok
	if not oWatch.IsRunning
		oWatch.Start()
	ok
	nRight = rightChars(cText)
	if nRight < len(cText)
		oTarget.Foreground = avBrush("#C73E1D")
		oStatus.Text = "A mistake at character " + (nRight + 1)
	else
		oTarget.Foreground = avBrush("#222222")
		oStatus.Text = "" + nRight + " of " + len(cTarget) + " characters"
	ok
	if cText = cTarget
		oWatch.Stop()
		lDone = True
		oStatus.Text = "Done! " + wordsPerMinute(len(cTarget),oWatch.ElapsedMilliseconds / 1000) + " words a minute"
	ok
