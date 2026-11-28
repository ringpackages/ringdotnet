# the checks of 10_textbox_echo.ring: run with  ring 10_textbox_echo.ring --selftest

func selfTest

	oName.Text = "Ann"
	avPump()
	dnAssert("the greeting follows the name",oGreeting.Text,"Hello, Ann!")
	oName.Text = ""
	avPump()
	dnAssert("an empty name",oGreeting.Text,"Hello, stranger")
	oSecret.Text = "abc"
	avPump()
	dnAssert("a weak password",oStrength.Text,"Password: weak (3)")
	oSecret.Text = "abcdefgh"
	avPump()
	dnAssert("a good password",oStrength.Text,"Password: good (8)")
	dnAssert("the password character",oSecret.PasswordChar,"*")
	oNotes.Text = "one" + nl + "two" + nl + "three"
	avPump()
	dnAssert("the characters and lines",oCount.Text,"13 characters, 3 lines")
	dnAssert("the read only box",oLocked.IsReadOnly,True)
	dnAssert("the watermark",oName.Watermark,"Type your name")
