# the checks of 18_treeview.ring: run with  ring 18_treeview.ring --selftest

func selfTest

	dnAssert("one root",oTree.Items.Count,1)
	dnAssert("the project has three children",oProject.Items.Count,3)
	dnAssert("the root is expanded",oProject.IsExpanded,True)
	dnAssert("the source folder is closed",oSource.IsExpanded,False)
	dnAssert("all the items of the tree",countItems(oProject),9)
	oSource.IsExpanded = True
	dnAssert("a folder opens",oSource.IsExpanded,True)
	oTree.SelectedItem = oSource.Items.toList()[2]
	avPump()
	dnAssert("the selected file",oPath.Text,"Selected: helpers.ring")
	dnAssert("the selected item",oTree.SelectedItem.Header,"helpers.ring")
