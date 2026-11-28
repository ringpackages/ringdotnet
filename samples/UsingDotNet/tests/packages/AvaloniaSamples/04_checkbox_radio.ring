# Check boxes and radio buttons: the IsCheckedChanged event

load "avalonia.ring"
avUse()

oWindow = avWindow("Choices",340,260)
oPanel = new StackPanel()
oPanel {
	Spacing = 6
	Margin = avThickness(16)
}
oWindow.Content = oPanel
oBold = new CheckBox()
oBold {
	Content = "Bold"
	setIsCheckedChangedEvent("changed()")
}
oItalic = new CheckBox()
oItalic {
	Content = "Italic"
	setIsCheckedChangedEvent("changed()")
}
oSmall = new RadioButton()
oSmall {
	Content = "Small"
	GroupName = "size"
	IsChecked = True
	setIsCheckedChangedEvent("changed()")
}
oLarge = new RadioButton()
oLarge {
	Content = "Large"
	GroupName = "size"
	setIsCheckedChangedEvent("changed()")
}
oSample = avText("Sample text")
oPanel {
	Children.Add(oBold)
	Children.Add(oItalic)
	Children.Add(oSmall)
	Children.Add(oLarge)
	Children.Add(oSample)
}
changed()

avRun(oWindow)

# --------------------------------------------------------------------------

func changed

	if oBold.IsChecked
		oSample.FontWeight = "Bold"
	else
		oSample.FontWeight = "Normal"
	ok
	if oItalic.IsChecked
		oSample.FontStyle = "Italic"
	else
		oSample.FontStyle = "Normal"
	ok
	if oLarge.IsChecked
		oSample.FontSize = 28
	else
		oSample.FontSize = 14
	ok
