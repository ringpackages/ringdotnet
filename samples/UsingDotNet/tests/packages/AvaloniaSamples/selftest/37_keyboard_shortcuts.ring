# the checks of 37_keyboard_shortcuts.ring: run with  ring 37_keyboard_shortcuts.ring --selftest

func selfTest

	dnAssert("Ctrl+S is Save",commandOf("S","Control"),"Save")
	dnAssert("S alone is nothing",commandOf("S","None"),"")
	dnAssert("Ctrl+X is not a shortcut",commandOf("X","Control"),"")
	dnAssert("Ctrl+Shift+N is New",commandOf("N","Control, Shift"),"New")
	pressKey("N","Control")
	pressKey("S","Control")
	pressKey("S","None")
	dnAssert("two shortcuts were used",oLog.Items.Count,2)
	dnAssert("the last command",oLast.Text,"Save (Ctrl+S)")

# a key event of the window with modifiers
func pressKey cName, cModifiers

	oKey = new KeyEventArgs()
	oKey.RoutedEvent = oWindow.KeyDownEvent
	oKey.Key = cName
	oKey.KeyModifiers = cModifiers
	oWindow.RaiseEvent(oKey)
