# the checks of 16_expander.ring: run with  ring 16_expander.ring --selftest

func selfTest

	dnAssert("one section is open at first",openCount(),1)
	oLicense.IsExpanded = True
	avPump()
	dnAssert("two sections are open",oStatus.Text,"Open sections: 2")
	dnAssert("the header",oLicense.Header,"License")
	collapseAll()
	avPump()
	dnAssert("all sections are closed",openCount(),0)
	dnAssert("the status",oStatus.Text,"Open sections: 0")
	avClick(oPanel.Children.toList()[4])
	dnAssert("the button still works",openCount(),0)
