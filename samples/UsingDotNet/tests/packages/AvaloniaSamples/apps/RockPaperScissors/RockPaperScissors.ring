# Rock, paper, scissors against the computer: three buttons, the choice of the computer, the result and the score

load "../../avalonia.ring"
avUse()

aNames = ["Rock","Paper","Scissors"]
nWins = 0
nLosses = 0
nDraws = 0

oWindow = avWindow("Rock paper scissors",380,260)
oPanel = avStack(12,16)
oWindow.Content = oPanel
oBar = avRow(8)
for nChoice = 1 to 3
	oBar.Children.Add(avButton(aNames[nChoice],"choose(" + nChoice + ")"))
next
oResult = avText("Choose a hand")
oResult.FontSize = 20
oScore = avText("")
oPanel {
	Children.Add(oBar)
	Children.Add(oResult)
	Children.Add(oScore)
}
showScore()

avRun(oWindow)

# --------------------------------------------------------------------------

# 1 beats 3, 2 beats 1, 3 beats 2: the result for the player (1 win, 0 draw, -1 loss)
func outcome nPlayer, nComputer

	if nPlayer = nComputer
		return 0
	ok
	if (nPlayer = 1 and nComputer = 3) or (nPlayer = 2 and nComputer = 1) or (nPlayer = 3 and nComputer = 2)
		return 1
	ok
	return -1

# the player chose a hand, the computer chooses one at random
func choose nPlayer

	chooseAgainst(nPlayer,random(2) + 1)

func chooseAgainst nPlayer, nComputer

	nResult = outcome(nPlayer,nComputer)
	switch nResult
	on 1
		nWins++
		cText = "You win"
	on -1
		nLosses++
		cText = "You lose"
	other
		nDraws++
		cText = "A draw"
	off
	oResult.Text = aNames[nPlayer] + " against " + aNames[nComputer] + ": " + cText
	showScore()

func showScore

	oScore.Text = "Wins " + nWins + "   Losses " + nLosses + "   Draws " + nDraws
