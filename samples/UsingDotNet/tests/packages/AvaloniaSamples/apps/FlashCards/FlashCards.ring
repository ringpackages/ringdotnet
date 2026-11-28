# Flash cards: a question on a card; Flip shows the answer; mark the card as known or to review; the known cards leave the pile

load "../../avalonia.ring"
avUse()

# [question, answer]
aCards = [
	["Ring: a function that gives back a value uses which keyword?","return"],
	["Ring: how do you start a comment?","With the # sign"],
	["Ring: which keyword ends an if block?","ok"],
	["Ring: the first item of a list has which index?","1"],
	["Ring: how do you create an object of a class?","new ClassName"],
	["Ring: which function gives the length of a list?","len()"]
]
aPile = []          # the numbers of the cards that are not known yet
nCurrent = 0
lShowingAnswer = False
nKnown = 0

oWindow = avWindow("Flash cards",440,340)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oStatus = avText("")
oCard = new Border()
oCard {
	Height = 120
	Background = avBrush("#FDF6E3")
	BorderBrush = avBrush("#888888")
	BorderThickness = avThickness(2)
	CornerRadius = (new CornerRadius).Parse("10")
	Padding = avThickness(14)
}
oText = avText("")
oText.FontSize = 18
oText.TextWrapping = "Wrap"
oText.VerticalAlignment = "Center"
oCard.Child = oText
oFlip = avButton("Flip","flip()")
oKnown = avButton("I know it","known()")
oReview = avButton("Review again","review()")
oRow = avRow(8)
oRow {
	Children.Add(oFlip)
	Children.Add(oKnown)
	Children.Add(oReview)
}
oPanel {
	Children.Add(oStatus)
	Children.Add(oCard)
	Children.Add(oRow)
	Children.Add(avButton("Start again","restart()"))
}
restart()

avRun(oWindow)

# --------------------------------------------------------------------------

func restart

	aPile = []
	for nCard = 1 to len(aCards)
		aPile + nCard
	next
	nKnown = 0
	nextCard()

# the next card of the pile (the first one)
func nextCard

	lShowingAnswer = False
	if len(aPile) = 0
		oText.Text = "All cards are known!"
		oStatus.Text = "Known: " + nKnown + " of " + len(aCards)
		oFlip.IsEnabled = False
		oKnown.IsEnabled = False
		oReview.IsEnabled = False
		return
	ok
	nCurrent = aPile[1]
	oText.Text = aCards[nCurrent][1]
	oStatus.Text = "Known: " + nKnown + " of " + len(aCards) + "   Cards left: " + len(aPile)
	oFlip.IsEnabled = True
	oKnown.IsEnabled = True
	oReview.IsEnabled = True

func flip

	lShowingAnswer = not lShowingAnswer
	if lShowingAnswer
		oText.Text = aCards[nCurrent][2]
		oCard.Background = avBrush("#E8F1F2")
	else
		oText.Text = aCards[nCurrent][1]
		oCard.Background = avBrush("#FDF6E3")
	ok

func known

	del(aPile,1)
	nKnown++
	oCard.Background = avBrush("#FDF6E3")
	nextCard()

# the card goes to the end of the pile
func review

	nCard = aPile[1]
	del(aPile,1)
	aPile + nCard
	oCard.Background = avBrush("#FDF6E3")
	nextCard()
