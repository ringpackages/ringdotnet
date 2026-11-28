# A chat with bubbles: your messages on the right, the replies of a simple bot on the left; the list scrolls to the last message

load "../../avalonia.ring"
avUse()

aReplies = [["hello","Hello! How can I help?"],["time","I do not have a clock, but your computer has one."],["name","I am a small bot written in Ring."],["bye","Goodbye!"]]
nMessages = 0

oWindow = avWindow("Chat",420,480)
oDock = new DockPanel()
oDock.Margin = avThickness(10)
oWindow.Content = oDock
oRow = new DockPanel()
oSend = avButton("Send","send()")
oRow.SetDock(oSend,"Right")
oInput = new TextBox()
oInput.Watermark = "Type a message (try hello, time, name or bye)"
oRow {
	Children.Add(oSend)
	Children.Add(oInput)
}
oDock.SetDock(oRow,"Bottom")
oScroll = new ScrollViewer()
oMessages = avStack(6,4)
oScroll.Content = oMessages
oDock {
	Children.Add(oRow)
	Children.Add(oScroll)
}
bubble("Say hello to the bot",False)

avRun(oWindow)

# --------------------------------------------------------------------------

# a bubble with a text, on the right for the user and on the left for the bot
func bubble cText, lUser

	oBubble = new Border()
	oBubble.CornerRadius = (new CornerRadius).Parse("12")
	oBubble.Padding = avThickness(10)
	oBubble.MaxWidth = 280
	oText = avText(cText)
	oText.TextWrapping = "Wrap"
	if lUser
		oBubble.Background = avBrush("#2E86AB")
		oBubble.HorizontalAlignment = "Right"
		oText.Foreground = avBrush("White")
	else
		oBubble.Background = avBrush("#E6E6E6")
		oBubble.HorizontalAlignment = "Left"
	ok
	oBubble.Child = oText
	oMessages.Children.Add(oBubble)
	nMessages++
	oScroll.ScrollToEnd()

# the answer of the bot: the first reply whose key word is in the message
func answerTo cText

	cLower = lower(cText)
	for aReply in aReplies
		if substr(cLower,aReply[1]) > 0
			return aReply[2]
		ok
	next
	return "I do not understand: " + cText

func send

	cText = oInput.Text
	if not isstring(cText) or trim(cText) = ""
		return
	ok
	bubble(trim(cText),True)
	bubble(answerTo(cText),False)
	oInput.Text = ""
