# A to-do list: add tasks, mark them done, remove them, filter the list; the tasks are kept in a Ring list and shown in a list box

load "../../avalonia.ring"
avUse()

aTasks = []          # [text, done]
cFilter = "All"

oWindow = avWindow("To-do list",420,460)
oDock = new DockPanel()
oDock.Margin = avThickness(12)
oWindow.Content = oDock

# the row for a new task
oAddRow = new DockPanel()
oAddRow.Margin = avThickness(0)
oAdd = avButton("Add","addTask()")
oAddRow.SetDock(oAdd,"Right")
oNew = new TextBox()
oNew.Watermark = "What has to be done?"
oAddRow {
	Children.Add(oAdd)
	Children.Add(oNew)
}
oDock.SetDock(oAddRow,"Top")

# the filters
oFilters = new StackPanel()
oFilters {
	Orientation = "Horizontal"
	Spacing = 6
	Margin = avMargin(0,8,0,8)
}
for cName in ["All","Open","Done"]
	oFilters.Children.Add(avButton(cName,'setFilter("' + cName + '")'))
next
oDock.SetDock(oFilters,"Top")

# the buttons and the status at the bottom
oStatus = avText("")
oStatus.Margin = avMargin(0,8,0,0)
oDock.SetDock(oStatus,"Bottom")
oActions = new StackPanel()
oActions {
	Orientation = "Horizontal"
	Spacing = 6
}
oActions {
	Children.Add(avButton("Done / not done","toggleTask()"))
	Children.Add(avButton("Remove","removeTask()"))
	Children.Add(avButton("Clear done","clearDone()"))
}
oDock.SetDock(oActions,"Bottom")

oList = new ListBox()
oDock {
	Children.Add(oAddRow)
	Children.Add(oFilters)
	Children.Add(oStatus)
	Children.Add(oActions)
	Children.Add(oList)
}
showTasks()

avRun(oWindow)

# --------------------------------------------------------------------------

func addTask

	cText = oNew.Text
	if not isstring(cText) or trim(cText) = ""
		return
	ok
	aTasks + [trim(cText),False]
	oNew.Text = ""
	showTasks()

# the index in the list of tasks of the selected line (0 when nothing is selected)
func selectedTask

	nLine = oList.SelectedIndex
	if nLine < 0
		return 0
	ok
	nShown = 0
	nTasks = len(aTasks)
	for nTask = 1 to nTasks
		if visible(aTasks[nTask])
			nShown++
			if nShown = nLine + 1
				return nTask
			ok
		ok
	next
	return 0

func toggleTask

	nTask = selectedTask()
	if nTask > 0
		aTasks[nTask][2] = not aTasks[nTask][2]
		showTasks()
	ok

func removeTask

	nTask = selectedTask()
	if nTask > 0
		del(aTasks,nTask)
		showTasks()
	ok

func clearDone

	for nTask = len(aTasks) to 1 step -1
		if aTasks[nTask][2]
			del(aTasks,nTask)
		ok
	next
	showTasks()

func setFilter cName

	cFilter = cName
	showTasks()

# a task that the filter shows
func visible aTask

	return cFilter = "All" or (cFilter = "Open" and not aTask[2]) or (cFilter = "Done" and aTask[2])

# the list box and the status follow the tasks and the filter
func showTasks

	oList.Items.Clear()
	nOpen = 0
	for aTask in aTasks
		if not aTask[2]
			nOpen++
		ok
		if visible(aTask)
			if aTask[2]
				oList.Items.Add("[x] " + aTask[1])
			else
				oList.Items.Add("[ ] " + aTask[1])
			ok
		ok
	next
	oStatus.Text = "" + nOpen + " open, " + (len(aTasks) - nOpen) + " done"
