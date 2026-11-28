# the checks of 25_window_state.ring: run with  ring 25_window_state.ring --selftest

func selfTest

	dnAssert("the start info",oInfo.Text,"Width 420, state Normal")
	oTitle.Text = "A new title"
	avPump()
	dnAssert("the title follows the text box",oWindow.Title,"A new title")
	wider()
	dnAssert("a wider window",oWindow.Width,460)
	narrower()
	narrower()
	dnAssert("a narrower window",oWindow.Width,380)
	oTopmost.IsChecked = True
	avPump()
	dnAssert("always on top",oWindow.Topmost,True)
	oTopmost.IsChecked = False
	avPump()
	dnAssert("not on top",oWindow.Topmost,False)
	dnAssert("the window can be resized",oWindow.CanResize,True)
