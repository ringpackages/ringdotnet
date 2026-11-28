# the checks of 36_listbox_multi.ring: run with  ring 36_listbox_multi.ring --selftest

func selfTest

	dnAssert("nothing is selected",oInfo.Text,"0 of 8 selected")
	oList.SelectAll()
	dnAssert("all are selected",oInfo.Text,"8 of 8 selected")
	oList.UnselectAll()
	dnAssert("none is selected",oInfo.Text,"0 of 8 selected")
	oList.SelectedItems.Add("Beta")
	oList.SelectedItems.Add("Delta")
	dnAssert("two are selected",oInfo.Text,"2 of 8 selected")
	invert()
	dnAssert("the others are selected after an inversion",oInfo.Text,"6 of 8 selected")
	dnAssert("Beta is not selected now",oList.SelectedItems.Contains("Beta"),False)
	dnAssert("Alpha is selected now",oList.SelectedItems.Contains("Alpha"),True)
	dnAssert("the selection mode",oList.SelectionMode,"Multiple")
