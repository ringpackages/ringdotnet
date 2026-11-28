# Borders: thickness, corner radius, background and a shadow (BoxShadow); a slider changes the radius

load "avalonia.ring"
avUse()

oWindow = avWindow("Borders",380,300)
oPanel = avStack(12,16)
oWindow.Content = oPanel
oCard = new Border()
oCard {
	Width = 240
	Height = 110
	Background = avBrush("White")
	BorderBrush = avBrush("#2E86AB")
	BorderThickness = avThickness(2)
	CornerRadius = (new CornerRadius).Parse("12")
	BoxShadow = (new BoxShadows).Parse("4 6 12 0 #55000000")
	Padding = avThickness(12)
}
oCard.Child = avText("A card with a rounded border and a shadow")
oRadius = new Slider()
oRadius {
	Minimum = 0
	Maximum = 55
	Value = 12
	setValueChangedEvent("radiusChanged()")
}
oInfo = avText("Radius: 12")
oPanel {
	Children.Add(oCard)
	Children.Add(oRadius)
	Children.Add(oInfo)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func radiusChanged

	nRadius = floor(oRadius.Value)
	oCard.CornerRadius = (new CornerRadius).Parse("" + nRadius)
	oInfo.Text = "Radius: " + nRadius
