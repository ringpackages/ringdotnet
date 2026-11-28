# Morse code: a text becomes dots and dashes and back; the Play button shows the signal on a light that goes on and off with a timer

load "../../avalonia.ring"
avUse()

aLetters = ["A",".-","B","-...","C","-.-.","D","-..","E",".","F","..-.","G","--.","H","....","I","..","J",".---","K","-.-","L",".-..","M","--",
	"N","-.","O","---","P",".--.","Q","--.-","R",".-.","S","...","T","-","U","..-","V","...-","W",".--","X","-..-","Y","-.--","Z","--..",
	"0","-----","1",".----","2","..---","3","...--","4","....-","5",".....","6","-....","7","--...","8","---..","9","----."]
aSignal = []          # the steps of the light: 1 on, 0 off, one for each unit of time
nStep = 0
lBusy = False

oWindow = avWindow("Morse code",480,340)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oText = new TextBox()
oText.Watermark = "Type a text"
oText.setTextChangedEvent("textChanged()")
oMorse = new TextBox()
oMorse.Watermark = "Or type dots and dashes (a space between letters, / between words)"
oMorse.setTextChangedEvent("morseChanged()")
oLight = new Ellipse()
oLight.Width = 40
oLight.Height = 40
oLight.Fill = avBrush("#333333")
oLight.HorizontalAlignment = "Center"
oPanel {
	Children.Add(avText("Text"))
	Children.Add(oText)
	Children.Add(avText("Morse"))
	Children.Add(oMorse)
	Children.Add(oLight)
	Children.Add(avButton("Play","play()"))
}
oTimer = new DispatcherTimer()
oTimer.Interval = dnStatic("System.TimeSpan","FromMilliseconds",[100])
oTimer.setTickEvent("stepLight()")

avRun(oWindow)

# --------------------------------------------------------------------------

func codeOf cLetter

	nAt = find(aLetters,upper(cLetter))
	if nAt > 0 and nAt % 2 = 1
		return aLetters[nAt + 1]
	ok
	return ""

func letterOf cCode

	for nAt = 2 to len(aLetters) step 2
		if aLetters[nAt] = cCode
			return aLetters[nAt - 1]
		ok
	next
	return "?"

# a text as Morse code: letters apart by a space, words by /
func toMorse cText

	cResult = ""
	for cChar in cText
		if cChar = " "
			cResult += " / "
		else
			cCode = codeOf(cChar)
			if cCode != ""
				if cResult != "" and right(cResult,1) != " "
					cResult += " "
				ok
				cResult += cCode
			ok
		ok
	next
	return trim(cResult)

func fromMorse cMorse

	cResult = ""
	for cWord in str2list(substr(cMorse," / ",nl))
		if cResult != ""
			cResult += " "
		ok
		for cCode in str2list(substr(trim(cWord)," ",nl))
			if cCode != ""
				cResult += letterOf(cCode)
			ok
		next
	next
	return cResult

func textOf oBox

	cText = oBox.Text
	if isstring(cText)
		return cText
	ok
	return ""

func textChanged

	if not lBusy
		lBusy = True
		oMorse.Text = toMorse(textOf(oText))
		lBusy = False
	ok

func morseChanged

	if not lBusy
		lBusy = True
		oText.Text = fromMorse(textOf(oMorse))
		lBusy = False
	ok

# the light: a dot is one unit on, a dash three, one unit off between signs, three between letters, seven between words
func signalOf cMorse

	aSteps = []
	nSigns = len(cMorse)
	for nSign = 1 to nSigns
		cSign = cMorse[nSign]
		if cSign = "."
			aSteps + 1
			aSteps + 0
		but cSign = "-"
			aSteps + 1
			aSteps + 1
			aSteps + 1
			aSteps + 0
		but cSign = " " and cMorse[nSign + 1] != "/" and cMorse[nSign - 1] != "/"
			aSteps + 0
			aSteps + 0
		but cSign = "/"
			for nGap = 1 to 4
				aSteps + 0
			next
		ok
	next
	return aSteps

func play

	aSignal = signalOf(textOf(oMorse))
	nStep = 0
	if len(aSignal) > 0
		oTimer.Start()
	ok

func stepLight

	nStep++
	if nStep > len(aSignal)
		oTimer.Stop()
		oLight.Fill = avBrush("#333333")
		return
	ok
	if aSignal[nStep] = 1
		oLight.Fill = avBrush("#FFD93D")
	else
		oLight.Fill = avBrush("#333333")
	ok
