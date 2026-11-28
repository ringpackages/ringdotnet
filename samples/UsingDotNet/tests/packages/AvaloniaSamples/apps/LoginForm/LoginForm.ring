# A login and registration form with validation: the rules are checked as you type and the button is enabled only when all of them are met

load "../../avalonia.ring"
avUse()

aUsers = [["admin","Secret123"]]          # [name, password]
lLoggedIn = False

oWindow = avWindow("Login",400,420)
oPanel = avStack(6,16)
oWindow.Content = oPanel
oName = new TextBox()
oName.Watermark = "User name"
oName.setTextChangedEvent("validate()")
oNameError = error()
oPassword = new TextBox()
oPassword.PasswordChar = "*"
oPassword.Watermark = "Password"
oPassword.setTextChangedEvent("validate()")
oPasswordError = error()
oRepeat = new TextBox()
oRepeat.PasswordChar = "*"
oRepeat.Watermark = "Repeat the password (to register)"
oRepeat.setTextChangedEvent("validate()")
oRepeatError = error()
oLogin = avButton("Log in","login()")
oRegister = avButton("Register","register()")
oMessage = avText("")
oMessage.FontSize = 16
oRow = avRow(8)
oRow {
	Children.Add(oLogin)
	Children.Add(oRegister)
}
oPanel {
	Children.Add(oName)
	Children.Add(oNameError)
	Children.Add(oPassword)
	Children.Add(oPasswordError)
	Children.Add(oRepeat)
	Children.Add(oRepeatError)
	Children.Add(oRow)
	Children.Add(oMessage)
}
validate()

avRun(oWindow)

# --------------------------------------------------------------------------

# a red text for the message of a rule that is not met
func error

	oText = avText("")
	oText.Foreground = avBrush("#C73E1D")
	oText.FontSize = 12
	return oText

func textOf oBox

	cText = oBox.Text
	if isstring(cText)
		return cText
	ok
	return ""

# the problem of a user name ("" when it is fine): at least 3 letters or digits
func nameProblem cName

	if len(cName) < 3
		return "The name needs at least 3 characters"
	ok
	for cChar in cName
		if not (isalpha(cChar) or isdigit(cChar) or cChar = "_")
			return "Use letters, digits and _ only"
		ok
	next
	return ""

# the problem of a password: 8 characters, a capital letter and a digit
func passwordProblem cPassword

	if len(cPassword) < 8
		return "The password needs at least 8 characters"
	ok
	if cPassword = lower(cPassword)
		return "The password needs a capital letter"
	ok
	lDigit = False
	for cChar in cPassword
		if isdigit(cChar)
			lDigit = True
		ok
	next
	if not lDigit
		return "The password needs a digit"
	ok
	return ""

func userIndex cName

	for nUser = 1 to len(aUsers)
		if aUsers[nUser][1] = cName
			return nUser
		ok
	next
	return 0

func validate

	if not isobject(oMessage)
		return
	ok
	cName = textOf(oName)
	cPassword = textOf(oPassword)
	cRepeat = textOf(oRepeat)
	oNameError.Text = ""
	oPasswordError.Text = ""
	oRepeatError.Text = ""
	if cName != ""
		oNameError.Text = nameProblem(cName)
	ok
	if cPassword != ""
		oPasswordError.Text = passwordProblem(cPassword)
	ok
	if cRepeat != "" and cRepeat != cPassword
		oRepeatError.Text = "The passwords are not the same"
	ok
	oLogin.IsEnabled = cName != "" and cPassword != ""
	oRegister.IsEnabled = nameProblem(cName) = "" and passwordProblem(cPassword) = "" and cRepeat = cPassword

func login

	nUser = userIndex(textOf(oName))
	if nUser > 0 and aUsers[nUser][2] = textOf(oPassword)
		lLoggedIn = True
		oMessage.Text = "Welcome, " + textOf(oName) + "!"
	else
		lLoggedIn = False
		oMessage.Text = "Wrong name or password"
	ok

func register

	if userIndex(textOf(oName)) > 0
		oMessage.Text = "That name is taken"
		return
	ok
	aUsers + [textOf(oName),textOf(oPassword)]
	oMessage.Text = "Registered " + textOf(oName) + ": " + len(aUsers) + " users"
