# Tool tips: a text that appears when the pointer rests on a control

load "avalonia.ring"
avUse()

oWindow = avWindow("Tool tips",360,200)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oSave = avButton("Save","")
oOpen = avButton("Open","")
oQuit = avButton("Quit","")
oTip = new ToolTip()
oTip.SetTip(oSave,"Save the document (Ctrl+S)")
oTip.SetTip(oOpen,"Open a document (Ctrl+O)")
oTip.SetTip(oQuit,"Close the program")
oTip.SetShowDelay(oSave,200)
oRow = avRow(8)
oRow {
	Children.Add(oSave)
	Children.Add(oOpen)
	Children.Add(oQuit)
}
oPanel {
	Children.Add(avText("Rest the pointer on a button"))
	Children.Add(oRow)
}

avRun(oWindow)
