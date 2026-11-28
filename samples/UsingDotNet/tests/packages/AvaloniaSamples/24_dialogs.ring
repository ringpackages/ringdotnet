# A second window: a dialog that is shown on top of the main window; it gives its answer back when it closes

load "avalonia.ring"
avUse()

oWindow = avWindow("Main window",380,200)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oAnswer = avText("No answer yet")
oPanel {
	Children.Add(avButton("Ask a question","ask()"))
	Children.Add(oAnswer)
}
oDialog = ""
cAnswer = ""

avRun(oWindow)

# --------------------------------------------------------------------------

# the dialog: a question and two buttons; it closes when one is pressed
func makeDialog cQuestion

	oBox = avWindow("Question",300,140)
	oBox.WindowStartupLocation = "CenterOwner"
	oContent = avStack(12,16)
	oContent.Children.Add(avText(cQuestion))
	oButtons = avRow(8)
	oButtons {
		Children.Add(avButton("Yes","answer('Yes')"))
		Children.Add(avButton("No","answer('No')"))
	}
	oContent.Children.Add(oButtons)
	oBox.Content = oContent
	return oBox

func ask

	oDialog = makeDialog("Do you like Avalonia?")
	oDialog.Show(oWindow)

func answer cText

	cAnswer = cText
	oAnswer.Text = "You said: " + cText
	oDialog.Close([])
