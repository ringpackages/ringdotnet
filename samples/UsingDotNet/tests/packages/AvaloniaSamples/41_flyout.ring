# A flyout: a small panel that opens next to a button with a question and two answers

load "avalonia.ring"
avUse()

oWindow = avWindow("Flyout",360,200)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oAnswer = avText("No answer yet")
oMenuButton = avButton("Delete the file","")
oFlyout = new Flyout()
oContent = avStack(8,10)
oContent {
	Children.Add(avText("Delete this file for ever?"))
}
oChoices = avRow(8)
oChoices {
	Children.Add(avButton("Delete","answer('Deleted')"))
	Children.Add(avButton("Keep","answer('Kept')"))
}
oContent.Children.Add(oChoices)
oFlyout.Content = oContent
oMenuButton.Flyout = oFlyout
oPanel {
	Children.Add(oMenuButton)
	Children.Add(oAnswer)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func answer cText

	oAnswer.Text = "The file was " + lower(cText)
	oFlyout.Hide()
