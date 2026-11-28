# A color mixer: three sliders make a color, a rectangle shows it, its code is written as text; a code that is typed moves the sliders

load "../../avalonia.ring"
avUse()

oWindow = avWindow("Color mixer",420,330)
oPanel = new StackPanel()
oPanel {
	Spacing = 8
	Margin = avThickness(16)
}
oWindow.Content = oPanel

oPreview = new Border()
oPreview {
	Height = 90
	CornerRadius = (new CornerRadius).Parse("8")
	BorderBrush = avBrush("#888888")
	BorderThickness = avThickness(1)
}
oPanel.Children.Add(oPreview)

oRed = channel("Red")
oGreen = channel("Green")
oBlue = channel("Blue")

oCode = new TextBox()
oCode {
	Watermark = "#RRGGBB"
	Width = 140
	HorizontalAlignment = "Left"
}
oCode.setTextChangedEvent("typed()")
oRow = new StackPanel()
oRow {
	Orientation = "Horizontal"
	Spacing = 8
}
oRow {
	Children.Add(avText("Code:"))
	Children.Add(oCode)
	Children.Add(avButton("Random","randomColor()"))
	Children.Add(avButton("Gray","gray()"))
}
oPanel.Children.Add(oRow)
lBusy = False
mix()

avRun(oWindow)

# --------------------------------------------------------------------------

# a slider from 0 to 255 with a name; it changes the color when it moves
func channel cName

	oLabel = avText(cName)
	oSlider = new Slider()
	oSlider {
		Minimum = 0
		Maximum = 255
		Value = 128
		setValueChangedEvent("mix()")
	}
	oPanel.Children.Add(oLabel)
	oPanel.Children.Add(oSlider)
	return oSlider

# the color of the three sliders: the rectangle and the code
func mix

	if lBusy
		return
	ok
	lBusy = True
	cHex = hex2(floor(oRed.Value)) + hex2(floor(oGreen.Value)) + hex2(floor(oBlue.Value))
	oPreview.Background = avBrush("#" + cHex)
	oCode.Text = "#" + cHex
	lBusy = False

# two hexadecimal digits
func hex2 nValue

	cDigits = "0123456789ABCDEF"
	return cDigits[floor(nValue / 16) + 1] + cDigits[nValue % 16 + 1]

# the code that was typed (when it is a whole code the sliders follow it)
func typed

	if lBusy
		return
	ok
	cText = oCode.Text
	if not isstring(cText) or len(cText) != 7 or left(cText,1) != "#"
		return
	ok
	lBusy = True
	oRed.Value = hex2num(substr(cText,2,2))
	oGreen.Value = hex2num(substr(cText,4,2))
	oBlue.Value = hex2num(substr(cText,6,2))
	oPreview.Background = avBrush(cText)
	lBusy = False

# a whole number from hexadecimal digits
func hex2num cText

	nValue = 0
	cDigits = "0123456789ABCDEF"
	for cChar in upper(cText)
		nPos = substr(cDigits,cChar)
		if nPos = 0
			return 0
		ok
		nValue = nValue * 16 + nPos - 1
	next
	return nValue

func randomColor

	oRed.Value = random(255)
	oGreen.Value = random(255)
	oBlue.Value = random(255)

func gray

	oRed.Value = 128
	oGreen.Value = 128
	oBlue.Value = 128
