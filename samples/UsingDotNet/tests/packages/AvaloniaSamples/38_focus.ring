# Focus: the text boxes tell when they get and lose the focus; a button moves the focus to a box

load "avalonia.ring"
avUse()

oWindow = avWindow("Focus",380,270)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oFirst = box("First box")
oSecond = box("Second box")
oThird = box("Third box")
oInfo = avText("No box has the focus")
oPanel {
	Children.Add(oFirst)
	Children.Add(oSecond)
	Children.Add(oThird)
	Children.Add(avButton("Focus the third box","oThird.Focus([])"))
	Children.Add(oInfo)
}
nGot = 0
nLost = 0

avRun(oWindow)

# --------------------------------------------------------------------------

func box cName

	oBox = new TextBox()
	oBox {
		Watermark = cName
		setGotFocusEvent("got()")
		setLostFocusEvent("lost()")
	}
	return oBox

func which

	for oBox in [oFirst,oSecond,oThird]
		if oBox.IsFocused
			return oBox.Watermark
		ok
	next
	return "none"

func got

	nGot++
	oInfo.Text = "Focus: " + which()

func lost

	nLost++
