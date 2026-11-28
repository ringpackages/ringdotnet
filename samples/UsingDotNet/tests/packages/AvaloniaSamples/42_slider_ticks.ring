# Sliders: ticks every 10 and a value that is shown rounded to the nearest tick, a free slider and a vertical slider

load "avalonia.ring"
avUse()

oWindow = avWindow("Sliders",420,300)
oPanel = avRow(24)
oPanel.Margin = avThickness(16)
oWindow.Content = oPanel
oLeft = avStack(10,0)
oSnap = new Slider()
oSnap {
	Minimum = 0
	Maximum = 100
	TickFrequency = 10
	TickPlacement = "BottomRight"
	Width = 220
	setValueChangedEvent("snapped()")
}
oSnapText = avText("")
oFree = new Slider()
oFree {
	Minimum = 0
	Maximum = 1
	Value = 0.5
	Width = 220
	setValueChangedEvent("freed()")
}
oFreeText = avText("")
oLeft {
	Children.Add(avText("Ticks every 10"))
	Children.Add(oSnap)
	Children.Add(oSnapText)
	Children.Add(avText("Free"))
	Children.Add(oFree)
	Children.Add(oFreeText)
}
oVertical = new Slider()
oVertical {
	Orientation = "Vertical"
	Minimum = 0
	Maximum = 50
	Value = 20
	Height = 200
}
oPanel {
	Children.Add(oLeft)
	Children.Add(oVertical)
}
snapped()
freed()

avRun(oWindow)

# --------------------------------------------------------------------------

# the nearest multiple of the tick frequency
func nearestTick nValue

	nTick = 10
	return floor(nValue / nTick + 0.5) * nTick

func snapped

	if isobject(oSnapText)
		oSnapText.Text = "Nearest tick: " + nearestTick(oSnap.Value)
	ok

func freed

	if isobject(oFreeText)
		oFreeText.Text = "Value: " + (floor(oFree.Value * 100 + 0.5) / 100)
	ok
