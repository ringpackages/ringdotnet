# Opacity, visibility and enabled: a slider fades a box, check boxes hide and disable a button; a hidden control leaves its space

load "avalonia.ring"
avUse()

oWindow = avWindow("Opacity and visibility",420,320)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oBox = new Border()
oBox {
	Height = 60
	Background = avBrush("#2E86AB")
	CornerRadius = (new CornerRadius).Parse("8")
}
oOpacity = new Slider()
oOpacity {
	Minimum = 0
	Maximum = 1
	Value = 1
	setValueChangedEvent("faded()")
}
oOpacityText = avText("")
oButton = avButton("A button","clicked()")
oVisible = check("Visible",True)
oEnabled = check("Enabled",True)
oClicks = avText("Clicks: 0")
nClicks = 0
oPanel {
	Children.Add(oBox)
	Children.Add(oOpacity)
	Children.Add(oOpacityText)
	Children.Add(oVisible)
	Children.Add(oEnabled)
	Children.Add(oButton)
	Children.Add(oClicks)
}
faded()

avRun(oWindow)

# --------------------------------------------------------------------------

func check cText, lChecked

	oBoxCheck = new CheckBox()
	oBoxCheck.Content = cText
	oBoxCheck.IsChecked = lChecked
	oBoxCheck.setIsCheckedChangedEvent("changed()")
	return oBoxCheck

func faded

	if isobject(oOpacityText)
		oBox.Opacity = oOpacity.Value
		oOpacityText.Text = "Opacity: " + (floor(oOpacity.Value * 100 + 0.5) / 100)
	ok

func changed

	if isobject(oEnabled)
		oButton.IsVisible = oVisible.IsChecked
		oButton.IsEnabled = oEnabled.IsChecked
	ok

func clicked

	nClicks++
	oClicks.Text = "Clicks: " + nClicks
