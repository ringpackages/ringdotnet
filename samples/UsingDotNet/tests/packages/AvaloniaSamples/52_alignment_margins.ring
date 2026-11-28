# Alignment and margins: a box in a bigger space; the alignments and the margin change where it is and how big (a layout lab)

load "avalonia.ring"
avUse()

oWindow = avWindow("Alignment",480,400)
oDock = new DockPanel()
oWindow.Content = oDock
oControls = avStack(6,10)
oControls.Width = 150
oDock.SetDock(oControls,"Left")
oHorizontal = choice(["Left","Center","Right","Stretch"],"horizontalChanged()")
oVertical = choice(["Top","Center","Bottom","Stretch"],"verticalChanged()")
oMargin = new Slider()
oMargin {
	Minimum = 0
	Maximum = 40
	Value = 0
	setValueChangedEvent("marginChanged()")
}
oInfo = avText("")
oInfo.TextWrapping = "Wrap"
oControls {
	Children.Add(avText("Horizontal"))
	Children.Add(oHorizontal)
	Children.Add(avText("Vertical"))
	Children.Add(oVertical)
	Children.Add(avText("Margin"))
	Children.Add(oMargin)
	Children.Add(oInfo)
}
oSpace = new Border()
oSpace.Background = avBrush("#EEEEEE")
oBox = new Border()
oBox {
	Width = 100
	Height = 70
	Background = avBrush("#2E86AB")
}
oSpace.Child = oBox
oDock {
	Children.Add(oControls)
	Children.Add(oSpace)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func choice aNames, cCode

	oList = new ComboBox()
	for cName in aNames
		oList.Items.Add(cName)
	next
	oList.SelectedIndex = 0
	oList.setSelectionChangedEvent(cCode)
	return oList

func horizontalChanged

	if isobject(oBox) and oHorizontal.SelectedIndex >= 0
		oBox.HorizontalAlignment = oHorizontal.SelectedItem
	ok

func verticalChanged

	if isobject(oBox) and oVertical.SelectedIndex >= 0
		oBox.VerticalAlignment = oVertical.SelectedItem
	ok

func marginChanged

	if isobject(oBox)
		oBox.Margin = avThickness(floor(oMargin.Value))
	ok

func layout

	oSpace.InvalidateMeasure()
	oSpace.Measure((new Size).@New([ :width = 300, :height = 300 ]))
	oSpace.Arrange((new Rect).Parse("0,0,300,300"))
	oInfo.Text = "The box is at " + floor(oBox.Bounds.X) + ", " + floor(oBox.Bounds.Y) + " and " + floor(oBox.Bounds.Width) + " x " + floor(oBox.Bounds.Height)
