# the checks of ChatBubbles.ring: run with  ring ChatBubbles.ring --selftest

func selfTest

	dnAssert("the first bubble",nMessages,1)
	oInput.Text = "Hello there"
	avClick(oSend)
	dnAssert("a message and a reply",nMessages,3)
	oBubbles = oMessages.Children.toList()
	dnAssert("the message is on the right",oBubbles[2].HorizontalAlignment,"Right")
	dnAssert("the reply is on the left",oBubbles[3].HorizontalAlignment,"Left")
	dnAssert("the text of the reply",oBubbles[3].Child.Text,"Hello! How can I help?")
	dnAssert("the color of the message",oBubbles[2].Background.Color.B,171)
	dnAssert("the box is cleared",isstring(oInput.Text) and oInput.Text != "",False)
	oInput.Text = "what is your name"
	avClick(oSend)
	dnAssert("the bot answers by key word",oMessages.Children.toList()[5].Child.Text,"I am a small bot written in Ring.")
	oInput.Text = "xyz"
	avClick(oSend)
	dnAssert("the bot does not understand",oMessages.Children.toList()[7].Child.Text,"I do not understand: xyz")
	oInput.Text = "   "
	avClick(oSend)
	dnAssert("an empty message is not sent",nMessages,7)
	dnAssert("the answer function",answerTo("BYE for now"),"Goodbye!")
