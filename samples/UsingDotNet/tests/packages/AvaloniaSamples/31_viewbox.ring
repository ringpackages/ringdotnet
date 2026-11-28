# A viewbox: its content is scaled to the space that it has; the Stretch property tells how

load "avalonia.ring"
avUse()

oWindow = avWindow("Viewbox",420,360)
oDock = new DockPanel()
oWindow.Content = oDock
oChoice = new ComboBox()
for cStretch in ["Uniform","UniformToFill","Fill","None"]
	oChoice.Items.Add(cStretch)
next
oChoice.SelectedIndex = 0
oChoice.Margin = avThickness(8)
oChoice.setSelectionChangedEvent("stretch()")
oDock.SetDock(oChoice,"Top")
oBox = new Viewbox()
oContent = new Border()
oContent {
	Width = 100
	Height = 50
	Background = avBrush("#2E86AB")
}
oContent.Child = avText("100 x 50")
oBox.Child = oContent
oDock {
	Children.Add(oChoice)
	Children.Add(oBox)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func stretch

	if oChoice.SelectedIndex >= 0
		oBox.Stretch = oChoice.SelectedItem
	ok
