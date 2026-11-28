# the checks of LoginForm.ring: run with  ring LoginForm.ring --selftest

func selfTest

	dnAssert("the buttons are disabled when the form is empty",oLogin.IsEnabled,False)
	dnAssert("a short name",nameProblem("ab"),"The name needs at least 3 characters")
	dnAssert("a name with a space",nameProblem("a b c"),"Use letters, digits and _ only")
	dnAssert("a good name",nameProblem("ring_2024"),"")
	dnAssert("a short password",passwordProblem("Ab1"),"The password needs at least 8 characters")
	dnAssert("no capital",passwordProblem("abcdefg1"),"The password needs a capital letter")
	dnAssert("no digit",passwordProblem("Abcdefgh"),"The password needs a digit")
	dnAssert("a good password",passwordProblem("Abcdefg1"),"")
	# wrong login
	type(oName,"admin")
	type(oPassword,"nope")
	avClick(oLogin)
	dnAssert("a wrong password",oMessage.Text,"Wrong name or password")
	type(oPassword,"Secret123")
	avClick(oLogin)
	dnAssert("the right password",oMessage.Text,"Welcome, admin!")
	dnAssert("the form can log in when it has a name and a password",oLogin.IsEnabled,True)
	# registration needs a good name, a good password and the same password again
	type(oName,"newuser")
	type(oPassword,"Secret456")
	dnAssert("the repeat is missing",oRegister.IsEnabled,False)
	type(oRepeat,"Secret45")
	dnAssert("the text of the difference",oRepeatError.Text,"The passwords are not the same")
	type(oRepeat,"Secret456")
	dnAssert("the registration is possible",oRegister.IsEnabled,True)
	avClick(oRegister)
	dnAssert("registered",oMessage.Text,"Registered newuser: 2 users")
	avClick(oRegister)
	dnAssert("a name that is taken",oMessage.Text,"That name is taken")
	type(oName,"ab")
	dnAssert("the text of the error of the name",oNameError.Text,"The name needs at least 3 characters")

# text in a box: the validation runs as the events are handled
func type oBox, cText

	oBox.Text = cText
	avPump()
