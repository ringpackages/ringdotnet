# Dice roller: roll one to six dice (the dots are drawn with ellipses), the sum is shown and the rolls are counted

load "../../avalonia.ring"
avUse()

aDice = []          # the values of the dice
aDots = [[],[5],[1,9],[1,5,9],[1,3,7,9],[1,3,5,7,9],[1,3,4,6,7,9]]          # the dots of a die: cells 1 to 9 of a 3 x 3 grid (the index is the value + 1)
nRolls = 0

oWindow = avWindow("Dice roller",420,330)
oPanel = avStack(10,14)
oWindow.Content = oPanel
oCount = new NumericUpDown()
oCount {
	Minimum = 1
	Maximum = 6
	Value = 2
}
oTable = new WrapPanel()
oTable.Height = 120
oSum = avText("")
oSum.FontSize = 22
oRolled = avText("Rolls: 0")
oBar = avRow(8)
oBar {
	Children.Add(avText("Dice:"))
	Children.Add(oCount)
	Children.Add(avButton("Roll","roll()"))
}
oPanel {
	Children.Add(oBar)
	Children.Add(oTable)
	Children.Add(oSum)
	Children.Add(oRolled)
}
roll()

avRun(oWindow)

# --------------------------------------------------------------------------

func roll

	nDice = floor(oCount.Value)
	aDice = []
	for nDie = 1 to nDice
		aDice + (random(5) + 1)
	next
	nRolls++
	show()

# the dice on the table, the sum and the number of rolls
func show

	oTable.Children.Clear()
	nSum = 0
	for nValue in aDice
		oTable.Children.Add(dieView(nValue))
		nSum += nValue
	next
	oSum.Text = "Sum: " + nSum
	oRolled.Text = "Rolls: " + nRolls

# a white square with the dots of a value
func dieView nValue

	oBorder = new Border()
	oBorder {
		Width = 64
		Height = 64
		Margin = avThickness(4)
		Background = avBrush("White")
		BorderBrush = avBrush("#333333")
		BorderThickness = avThickness(2)
		CornerRadius = (new CornerRadius).Parse("10")
	}
	oCanvas = new Canvas()
	for nCell in aDots[nValue + 1]
		oDot = new Ellipse()
		oDot.Width = 12
		oDot.Height = 12
		oDot.Fill = avBrush("#222222")
		oCanvas.SetLeft(oDot,8 + ((nCell - 1) % 3) * 17)
		oCanvas.SetTop(oDot,8 + floor((nCell - 1) / 3) * 17)
		oCanvas.Children.Add(oDot)
	next
	oBorder.Child = oCanvas
	return oBorder
