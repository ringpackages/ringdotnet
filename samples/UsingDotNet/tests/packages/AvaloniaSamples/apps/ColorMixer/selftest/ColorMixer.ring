# the checks of ColorMixer.ring: run with  ring ColorMixer.ring --selftest

func selfTest

	dnAssert("the start code is gray",oCode.Text,"#808080")
	oRed.Value = 255
	oGreen.Value = 0
	oBlue.Value = 16
	dnAssert("the code follows the sliders",oCode.Text,"#FF0010")
	dnAssert("the rectangle has the color: red",oPreview.Background.Color.R,255)
	dnAssert("the rectangle has the color: blue",oPreview.Background.Color.B,16)
	# a code that is typed moves the sliders
	oCode.Text = "#0A141E"
	avPump()
	dnAssert("the red slider",oRed.Value,10)
	dnAssert("the green slider",oGreen.Value,20)
	dnAssert("the blue slider",oBlue.Value,30)
	# a code that is not whole is ignored
	oCode.Text = "#12"
	avPump()
	dnAssert("an unfinished code changes nothing",oRed.Value,10)
	# the buttons
	oRow.Children.toList()[4].RaiseEvent((new RoutedEventArgs).@New([ :routedEvent = oRow.Children.toList()[4].ClickEvent ]))
	dnAssert("the gray button",oCode.Text,"#808080")
	randomColor()
	dnAssert("a random color is a whole code",len(oCode.Text),7)
	dnAssert("hexadecimal digits",hex2(255),"FF")
	dnAssert("hexadecimal to a number",hex2num("1f"),31)
