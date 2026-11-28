# the checks of 05_list_combo.ring: run with  ring 05_list_combo.ring --selftest

func selfTest

	dnAssert("five fruits",oList.Items.Count,5)
	dnAssert("three colors",oCombo.Items.Count,3)
	oList.SelectedIndex = 2
	dnAssert("the selected fruit",oFruit.Text,"Fruit: Cherry")
	oCombo.SelectedItem = "Blue"
	dnAssert("the selected color",oColor.Text,"Color: Blue")
	dnAssert("the index of the color",oCombo.SelectedIndex,2)
