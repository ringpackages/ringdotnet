# Text formatting: size, weight, style, wrapping, trimming and alignment of a TextBlock

load "avalonia.ring"
avUse()

oWindow = avWindow("Text formatting",480,420)
oDock = new DockPanel()
oWindow.Content = oDock
oControls = avStack(6,12)
oDock.SetDock(oControls,"Left")
oControls.Width = 170
oText = ""          # the text block that the controls format (made below)
oSize = new Slider()
oSize {
	Minimum = 8
	Maximum = 40
	Value = 16
	setValueChangedEvent("format()")
}
oBold = check("Bold")
oItalic = check("Italic")
oWrap = check("Wrap text")
oWrap.IsChecked = True
oUnderline = check("Underline")
oAlign = new ComboBox()
for cAlign in ["Left","Center","Right","Justify"]
	oAlign.Items.Add(cAlign)
next
oAlign.SelectedIndex = 0
oAlign.setSelectionChangedEvent("format()")
oControls {
	Children.Add(avText("Size"))
	Children.Add(oSize)
	Children.Add(oBold)
	Children.Add(oItalic)
	Children.Add(oUnderline)
	Children.Add(oWrap)
	Children.Add(avText("Alignment"))
	Children.Add(oAlign)
}
oText = new TextBlock()
oText {
	Text = "Avalonia draws text with its own layout engine: size, weight, style, wrapping, trimming and alignment are properties of a TextBlock."
	Margin = avThickness(12)
}
oDock {
	Children.Add(oControls)
	Children.Add(oText)
}
format()

avRun(oWindow)

# --------------------------------------------------------------------------

func check cText

	oBox = new CheckBox()
	oBox {
		Content = cText
		setIsCheckedChangedEvent("format()")
	}
	return oBox

func format

	if not isobject(oText) or not isobject(oAlign)
		return
	ok
	oText.FontSize = oSize.Value
	if oBold.IsChecked
		oText.FontWeight = "Bold"
	else
		oText.FontWeight = "Normal"
	ok
	if oItalic.IsChecked
		oText.FontStyle = "Italic"
	else
		oText.FontStyle = "Normal"
	ok
	if oWrap.IsChecked
		oText.TextWrapping = "Wrap"
	else
		oText.TextWrapping = "NoWrap"
	ok
	if oAlign.SelectedIndex >= 0
		oText.TextAlignment = oAlign.SelectedItem
	ok
