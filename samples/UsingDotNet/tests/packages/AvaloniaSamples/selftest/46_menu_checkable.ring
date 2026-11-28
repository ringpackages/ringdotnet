# the checks of 46_menu_checkable.ring: run with  ring 46_menu_checkable.ring --selftest

func selfTest

	dnAssert("the start text",oInfo.Text,"Shown: Toolbar, Status bar, size: Medium")
	oGrid.IsChecked = True
	avClick(oGrid)
	dnAssert("a check item that was checked",oGrid.ToggleType,"CheckBox")
	oSmall.IsChecked = True
	avClick(oSmall)
	dnAssert("the radio item is checked",oSmall.IsChecked,True)
	dnAssert("the group name",oSmall.GroupName,"size")
	oToolbar.IsChecked = False
	changed()
	dnAssert("an item that was unchecked",substr(oInfo.Text,"Toolbar"),0)
	dnAssert("the size shows",substr(oInfo.Text,"size: Small") > 0,True)
