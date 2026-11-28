# Progress bars: horizontal, vertical, with a text, and indeterminate; a button advances them

load "avalonia.ring"
avUse()

oWindow = avWindow("Progress bars",440,300)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oBar = new ProgressBar()
oBar {
	Minimum = 0
	Maximum = 100
	Value = 20
	ShowProgressText = True
	ProgressTextFormat = "{1:0}%"
	Height = 24
}
oBusy = new ProgressBar()
oBusy.IsIndeterminate = True
oVertical = new ProgressBar()
oVertical {
	Orientation = "Vertical"
	Minimum = 0
	Maximum = 100
	Value = 60
	Height = 100
}
oRow = avRow(10)
oRow {
	Children.Add(avButton("+10","advance(10)"))
	Children.Add(avButton("-10","advance(-10)"))
	Children.Add(avButton("Busy on/off","toggleBusy()"))
}
oPanel {
	Children.Add(oBar)
	Children.Add(oBusy)
	Children.Add(oVertical)
	Children.Add(oRow)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func advance nStep

	oBar.Value = min(100,max(0,oBar.Value + nStep))
	oVertical.Value = oBar.Value

func toggleBusy

	oBusy.IsIndeterminate = not oBusy.IsIndeterminate
