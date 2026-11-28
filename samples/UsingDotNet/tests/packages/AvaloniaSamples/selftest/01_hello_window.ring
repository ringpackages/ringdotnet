# the checks of 01_hello_window.ring: run with  ring 01_hello_window.ring --selftest  (the program loads this file and runs selfTest() once its window is open)

func selfTest

	dnAssert("the title of the window",oWindow.Title,"Hello Avalonia")
	dnAssert("the text",oText.Text,"Hello from Avalonia and Ring")
	dnAssert("the font size",oText.FontSize,22)
	dnAssert("the window is open",oWindow.IsVisible,True)
