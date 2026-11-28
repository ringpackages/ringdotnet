# Hangman: guess the word letter by letter; each wrong letter adds a part to the drawing

load "../../avalonia.ring"
avUse()

aWords = ["RING","AVALONIA","PROGRAM","WINDOW","BUTTON","KEYBOARD","FUNCTION","DOTNET"]
cWord = ""
cGuessed = ""
nWrong = 0
nMaxWrong = 6

oWindow = avWindow("Hangman",460,420)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oCanvas = new Canvas()
oCanvas.Height = 150
oCanvas.Background = avBrush("#F4F1DE")
aParts = []
addPart(new Ellipse(),"head",110,20,40,40)
addPart(new Rectangle(),"body",127,60,6,50)
addPart(new Rectangle(),"left arm",100,70,30,5)
addPart(new Rectangle(),"right arm",130,70,30,5)
addPart(new Rectangle(),"left leg",110,110,5,35)
addPart(new Rectangle(),"right leg",145,110,5,35)
oWordText = avText("")
oWordText.FontSize = 30
oWordText.HorizontalAlignment = "Center"
oStatus = avText("")
oLetters = new WrapPanel()
aLetters = []
for nLetter = 65 to 90
	cLetter = char(nLetter)
	oKey = avButton(cLetter,"guess('" + cLetter + "')")
	oKey.Width = 40
	oKey.Margin = avThickness(2)
	oLetters.Children.Add(oKey)
	aLetters + oKey
next
oPanel {
	Children.Add(oCanvas)
	Children.Add(oWordText)
	Children.Add(oStatus)
	Children.Add(oLetters)
	Children.Add(avButton("New word","newGame()"))
}
newGame()

avRun(oWindow)

# --------------------------------------------------------------------------

# a part of the drawing (a shape that shows when a wrong letter is guessed)
func addPart oShape, cName, nX, nY, nWidth, nHeight

	oShape.Width = nWidth
	oShape.Height = nHeight
	oShape.Fill = avBrush("#3D405B")
	oShape.IsVisible = False
	oCanvas.SetLeft(oShape,nX)
	oCanvas.SetTop(oShape,nY)
	oCanvas.Children.Add(oShape)
	aParts + oShape

func newGame

	cWord = aWords[random(len(aWords) - 1) + 1]
	startWord(cWord)

func startWord cNewWord

	cWord = cNewWord
	cGuessed = ""
	nWrong = 0
	for oPart in aParts
		oPart.IsVisible = False
	next
	for oKey in aLetters
		oKey.IsEnabled = True
	next
	show()

# the word with _ for the letters that are not guessed yet
func shown

	cText = ""
	for cChar in cWord
		if substr(cGuessed,cChar) > 0
			cText += cChar + " "
		else
			cText += "_ "
		ok
	next
	return trim(cText)

func guess cLetter

	if isOver() or substr(cGuessed,cLetter) > 0
		return
	ok
	cGuessed += cLetter
	aLetters[ascii(cLetter) - 64].IsEnabled = False
	if substr(cWord,cLetter) = 0
		nWrong++
		aParts[nWrong].IsVisible = True
	ok
	show()

func isWon

	return substr(shown(),"_") = 0

func isOver

	return nWrong >= nMaxWrong or isWon()

func show

	oWordText.Text = shown()
	if isWon()
		oStatus.Text = "You won!"
	but nWrong >= nMaxWrong
		oStatus.Text = "You lost: the word was " + cWord
	else
		oStatus.Text = "Wrong guesses: " + nWrong + " of " + nMaxWrong
	ok
