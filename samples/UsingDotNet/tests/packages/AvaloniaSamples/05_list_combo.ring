# A list box and a combo box: the SelectionChanged event

load "avalonia.ring"
avUse()

oWindow = avWindow("Lists",360,300)
oPanel = new StackPanel()
oPanel {
	Spacing = 8
	Margin = avThickness(16)
}
oWindow.Content = oPanel
oList = new ListBox()
oList {
	Height = 110
	setSelectionChangedEvent("listChanged()")
}
for cFruit in ["Apple","Banana","Cherry","Date","Elderberry"]
	oList.Items.Add(cFruit)
next
oCombo = new ComboBox()
oCombo {
	Width = 200
	setSelectionChangedEvent("comboChanged()")
}
for cColor in ["Red","Green","Blue"]
	oCombo.Items.Add(cColor)
next
oFruit = avText("Fruit: none")
oColor = avText("Color: none")
oPanel {
	Children.Add(oList)
	Children.Add(oFruit)
	Children.Add(oCombo)
	Children.Add(oColor)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func listChanged

	if oList.SelectedIndex >= 0
		oFruit.Text = "Fruit: " + oList.SelectedItem
	ok

func comboChanged

	if oCombo.SelectedIndex >= 0
		oColor.Text = "Color: " + oCombo.SelectedItem
	ok
