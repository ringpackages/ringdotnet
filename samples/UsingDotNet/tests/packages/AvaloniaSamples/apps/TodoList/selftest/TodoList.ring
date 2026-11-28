# the checks of TodoList.ring: run with  ring TodoList.ring --selftest

func selfTest

	dnAssert("an empty list",oList.Items.Count,0)
	add("buy milk")
	add("write the report")
	add("call Ann")
	dnAssert("three tasks",oList.Items.Count,3)
	dnAssert("the status",oStatus.Text,"3 open, 0 done")
	dnAssert("the first line",oList.Items.toList()[1],"[ ] buy milk")
	# an empty text adds nothing
	oNew.Text = "   "
	addTask()
	dnAssert("an empty task is not added",len(aTasks),3)
	# done / not done
	oList.SelectedIndex = 1
	toggleTask()
	dnAssert("a task is done",oList.Items.toList()[2],"[x] write the report")
	dnAssert("the status counts it",oStatus.Text,"2 open, 1 done")
	# the filters
	setFilter("Open")
	dnAssert("only the open tasks",oList.Items.Count,2)
	setFilter("Done")
	dnAssert("only the done tasks",oList.Items.Count,1)
	oList.SelectedIndex = 0
	toggleTask()
	dnAssert("the task is open again and leaves the done filter",oList.Items.Count,0)
	setFilter("All")
	# remove and clear
	oList.SelectedIndex = 0
	removeTask()
	dnAssert("a task is removed",len(aTasks),2)
	oList.SelectedIndex = 0
	toggleTask()
	clearDone()
	dnAssert("the done tasks are cleared",len(aTasks),1)
	dnAssert("what is left",aTasks[1][1],"call Ann")
	# the button of the window
	oNew.Text = "from the button"
	oAdd.RaiseEvent((new RoutedEventArgs).@New([ :routedEvent = oAdd.ClickEvent ]))
	dnAssert("the button adds the task",len(aTasks),2)

func add cText

	oNew.Text = cText
	addTask()
