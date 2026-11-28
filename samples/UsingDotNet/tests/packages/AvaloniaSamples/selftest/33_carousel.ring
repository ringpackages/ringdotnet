# the checks of 33_carousel.ring: run with  ring 33_carousel.ring --selftest

func selfTest

	dnAssert("four pages",oPages.Items.Count,4)
	dnAssert("the first page",oPages.SelectedIndex,0)
	nextPage()
	nextPage()
	dnAssert("the third page",oPages.SelectedIndex,2)
	dnAssert("the text",oInfo.Text,"Page 3 of 4")
	previousPage()
	dnAssert("back to the second page",oInfo.Text,"Page 2 of 4")
	nextPage()
	nextPage()
	nextPage()
	dnAssert("the carousel stops at the last page",oPages.SelectedIndex,3)
