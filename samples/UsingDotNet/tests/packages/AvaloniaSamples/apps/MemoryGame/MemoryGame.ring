# Memory game: eight pairs of cards face down; turn two at a time, a pair stays open; the moves are counted

load "../../avalonia.ring"
avUse()

aSymbols = ["A","B","C","D","E","F","G","H"]
aCards = []          # the symbol of each of the 16 cards
aOpen = []           # the cards that are turned now (at most two)
aFound = list(16)    # 1 when the card belongs to a pair that was found
nMoves = 0
nPairs = 0

oWindow = avWindow("Memory",360,440)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oInfo = avText("")
oInfo.FontSize = 18
oGrid = new UniformGrid()
oGrid.Columns = 4
oGrid.Rows = 4
oGrid.Height = 320
aButtons = []
for nCard = 1 to 16
	oCard = avButton("?","flip(" + nCard + ")")
	oCard {
		HorizontalAlignment = "Stretch"
		VerticalAlignment = "Stretch"
		HorizontalContentAlignment = "Center"
		VerticalContentAlignment = "Center"
		FontSize = 30
		Margin = avThickness(3)
	}
	aButtons + oCard
	oGrid.Children.Add(oCard)
next
oPanel {
	Children.Add(oInfo)
	Children.Add(oGrid)
	Children.Add(avButton("New game","newGame()"))
}
newGame()

avRun(oWindow)

# --------------------------------------------------------------------------

func newGame

	aCards = []
	for cSymbol in aSymbols
		aCards + cSymbol
		aCards + cSymbol
	next
	shuffle()
	deal()

# the cards in a random order
func shuffle

	for nCard = 16 to 2 step -1
		nOther = random(nCard - 1) + 1
		cTemp = aCards[nCard]
		aCards[nCard] = aCards[nOther]
		aCards[nOther] = cTemp
	next

# the cards face down, the counters at zero
func deal

	aOpen = []
	nMoves = 0
	nPairs = 0
	for nCard = 1 to 16
		aFound[nCard] = 0
		aButtons[nCard].Content = "?"
		aButtons[nCard].IsEnabled = True
	next
	show()

# the player turns a card
func flip nCard

	if aFound[nCard] = 1 or find(aOpen,nCard) > 0
		return
	ok
	if len(aOpen) = 2
		closeCards()
	ok
	aButtons[nCard].Content = aCards[nCard]
	aOpen + nCard
	if len(aOpen) = 2
		nMoves++
		if aCards[aOpen[1]] = aCards[aOpen[2]]
			for nPair in aOpen
				aFound[nPair] = 1
				aButtons[nPair].IsEnabled = False
			next
			nPairs++
			aOpen = []
		ok
	ok
	show()

# the two cards that do not match are turned face down
func closeCards

	for nPair in aOpen
		aButtons[nPair].Content = "?"
	next
	aOpen = []

func show

	if nPairs = 8
		oInfo.Text = "You won in " + nMoves + " moves!"
	else
		oInfo.Text = "Moves: " + nMoves + "   Pairs: " + nPairs + " of 8"
	ok
