# Long text in a narrow space: wrapping, trimming with an ellipsis and a limit of lines; a slider changes the width

load "avalonia.ring"
avUse()

cLong = "Avalonia can wrap a long text to several lines, cut it with an ellipsis or limit the number of lines that it uses."

oWindow = avWindow("Text trimming",460,380)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oWidth = new Slider()
oWidth {
	Minimum = 100
	Maximum = 420
	Value = 260
	setValueChangedEvent("resize()")
}
oWidthText = avText("")
oWrapped = sample("Wrap","None",0)
oTrimmed = sample("NoWrap","CharacterEllipsis",0)
oLimited = sample("Wrap","CharacterEllipsis",2)
oPanel {
	Children.Add(oWidth)
	Children.Add(oWidthText)
	Children.Add(avText("Wrap"))
	Children.Add(oWrapped)
	Children.Add(avText("One line with an ellipsis"))
	Children.Add(oTrimmed)
	Children.Add(avText("At most two lines"))
	Children.Add(oLimited)
}
resize()

avRun(oWindow)

# --------------------------------------------------------------------------

func sample cWrapping, cTrimming, nLines

	oText = new TextBlock()
	oText.Text = cLong
	oText.TextWrapping = cWrapping
	oText.TextTrimming = dnType("Avalonia.Media.TextTrimming, Avalonia.Base").getProp(cTrimming)
	if nLines > 0
		oText.MaxLines = nLines
	ok
	oText.HorizontalAlignment = "Left"
	return oText

func resize

	if not isobject(oLimited)
		return
	ok
	nWidth = floor(oWidth.Value)
	oWidthText.Text = "Width: " + nWidth
	oWrapped.Width = nWidth
	oTrimmed.Width = nWidth
	oLimited.Width = nWidth
