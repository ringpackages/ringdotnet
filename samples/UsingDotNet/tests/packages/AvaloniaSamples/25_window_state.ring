# The window: its title, size, state and position are properties that the program reads and changes

load "avalonia.ring"
avUse()

oWindow = avWindow("Window properties",420,260)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oTitle = new TextBox()
oTitle.Text = "Window properties"
oTitle.setTextChangedEvent("retitle()")
oInfo = avText("")
oRow = avRow(6)
oRow {
	Children.Add(avButton("Wider","wider()"))
	Children.Add(avButton("Narrower","narrower()"))
	Children.Add(avButton("Maximize","maximize()"))
	Children.Add(avButton("Restore","restore()"))
}
oTopmost = new CheckBox()
oTopmost.Content = "Always on top"
oTopmost.setIsCheckedChangedEvent("topmost()")
oPanel {
	Children.Add(avText("Title"))
	Children.Add(oTitle)
	Children.Add(oRow)
	Children.Add(oTopmost)
	Children.Add(oInfo)
}
showInfo()

avRun(oWindow)

# --------------------------------------------------------------------------

func showInfo

	oInfo.Text = "Width " + floor(oWindow.Width) + ", state " + oWindow.WindowState

func retitle

	cText = oTitle.Text
	if isstring(cText)
		oWindow.Title = cText
	ok

func wider

	oWindow.Width = oWindow.Width + 40
	showInfo()

func narrower

	oWindow.Width = oWindow.Width - 40
	showInfo()

func maximize

	oWindow.WindowState = "Maximized"
	showInfo()

func restore

	oWindow.WindowState = "Normal"
	showInfo()

func topmost

	oWindow.Topmost = oTopmost.IsChecked
