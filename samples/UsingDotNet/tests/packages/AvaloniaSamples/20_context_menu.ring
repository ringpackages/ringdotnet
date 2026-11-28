# A context menu (the right button) on a text box: commands that change the text

load "avalonia.ring"
avUse()

oWindow = avWindow("Context menu",420,240)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oBox = new TextBox()
oBox {
	Text = "Right click here"
	Height = 90
	AcceptsReturn = True
}
oMenu = new ContextMenu()
oUpper = item("Upper case","upperCase()")
oLower = item("Lower case","lowerCase()")
oClear = item("Clear","clearText()")
oMenu.Items.Add(oUpper)
oMenu.Items.Add(oLower)
oMenu.Items.Add(new Separator())
oMenu.Items.Add(oClear)
oBox.ContextMenu = oMenu
oInfo = avText("Commands used: 0")
nUsed = 0
oPanel {
	Children.Add(oBox)
	Children.Add(oInfo)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func item cHeader, cCode

	oItem = new MenuItem()
	oItem.Header = cHeader
	oItem.setClickEvent(cCode)
	return oItem

func used

	nUsed++
	oInfo.Text = "Commands used: " + nUsed

func textNow

	cText = oBox.Text
	if isstring(cText)
		return cText
	ok
	return ""

func upperCase

	oBox.Text = upper(textNow())
	used()

func lowerCase

	oBox.Text = lower(textNow())
	used()

func clearText

	oBox.Text = ""
	used()
