# Text boxes: the TextChanged event, a password box, a multi-line box, a read-only box and the Watermark

load "avalonia.ring"
avUse()

oWindow = avWindow("Text boxes",400,360)
oPanel = new StackPanel()
oPanel {
	Spacing = 8
	Margin = avThickness(16)
}
oWindow.Content = oPanel
oName = new TextBox()
oName {
	Watermark = "Type your name"
	setTextChangedEvent("nameChanged()")
}
oGreeting = avText("Hello, stranger")
oSecret = new TextBox()
oSecret {
	PasswordChar = "*"
	Watermark = "Password"
	setTextChangedEvent("secretChanged()")
}
oStrength = avText("Password: empty")
oNotes = new TextBox()
oNotes {
	AcceptsReturn = True
	TextWrapping = "Wrap"
	Height = 80
	setTextChangedEvent("notesChanged()")
}
oCount = avText("0 characters, 0 lines")
oLocked = new TextBox()
oLocked {
	Text = "This box is read only"
	IsReadOnly = True
}
oPanel {
	Children.Add(oName)
	Children.Add(oGreeting)
	Children.Add(oSecret)
	Children.Add(oStrength)
	Children.Add(oNotes)
	Children.Add(oCount)
	Children.Add(oLocked)
}

avRun(oWindow)

# --------------------------------------------------------------------------

# the text of a box: a box that has no text gives null, which is not a text
func textOf oBox

	cText = oBox.Text
	if isstring(cText)
		return cText
	ok
	return ""

func nameChanged

	cName = textOf(oName)
	if cName = ""
		oGreeting.Text = "Hello, stranger"
	else
		oGreeting.Text = "Hello, " + cName + "!"
	ok

func secretChanged

	nLength = len(textOf(oSecret))
	if nLength = 0
		oStrength.Text = "Password: empty"
	but nLength < 6
		oStrength.Text = "Password: weak (" + nLength + ")"
	else
		oStrength.Text = "Password: good (" + nLength + ")"
	ok

func notesChanged

	cText = textOf(oNotes)
	nLines = 0
	if len(cText) > 0
		nLines = len(str2list(substr(cText,char(13),"")))
	ok
	oCount.Text = "" + len(cText) + " characters, " + nLines + " lines"
