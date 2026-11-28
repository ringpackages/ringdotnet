# Number guess: the program thinks of a number from 1 to 100; every guess gets a hint and the guesses are counted

load "../../avalonia.ring"
avUse()

nSecret = 0
nGuesses = 0
lWon = False

oWindow = avWindow("Number guess",360,330)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oHint = avText("I am thinking of a number from 1 to 100")
oHint.TextWrapping = "Wrap"
oHint.FontSize = 16
oGuess = new NumericUpDown()
oGuess {
	Minimum = 1
	Maximum = 100
	Value = 50
}
oHistory = new ListBox()
oHistory.Height = 110
oCount = avText("Guesses: 0")
oPanel {
	Children.Add(oHint)
	Children.Add(oGuess)
	Children.Add(avButton("Guess","guess()"))
	Children.Add(oHistory)
	Children.Add(oCount)
	Children.Add(avButton("New game","newGame()"))
}
newGame()

avRun(oWindow)

# --------------------------------------------------------------------------

func newGame

	nSecret = random(99) + 1
	nGuesses = 0
	lWon = False
	oHistory.Items.Clear()
	oHint.Text = "I am thinking of a number from 1 to 100"
	oCount.Text = "Guesses: 0"

func guess

	if lWon
		return
	ok
	nValue = floor(oGuess.Value)
	nGuesses++
	if nValue < nSecret
		cHint = "too low"
	but nValue > nSecret
		cHint = "too high"
	else
		cHint = "correct!"
		lWon = True
	ok
	oHistory.Items.Add("" + nValue + " is " + cHint)
	oCount.Text = "Guesses: " + nGuesses
	if lWon
		oHint.Text = "You found " + nSecret + " in " + nGuesses + " guesses"
	else
		oHint.Text = "" + nValue + " is " + cHint
	ok
