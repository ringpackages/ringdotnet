# the checks of 08_menu_tabs.ring: run with  ring 08_menu_tabs.ring --selftest

func selfTest

	dnAssert("two menus",oMenu.Items.Count,2)
	dnAssert("two tabs",oTabs.Items.Count,2)
	oEvent = (new RoutedEventArgs).@New([ :routedEvent = oNew.ClickEvent ])
	oNew.RaiseEvent(oEvent)
	oNew.RaiseEvent(oEvent)
	dnAssert("two notes",oNoteList.Items.Count,2)
	dnAssert("the status",oStatus.Text,"Added note 2")
	oAbout.RaiseEvent((new RoutedEventArgs).@New([ :routedEvent = oAbout.ClickEvent ]))
	dnAssert("the info tab is selected",oTabs.SelectedIndex,1)
	oClear.RaiseEvent((new RoutedEventArgs).@New([ :routedEvent = oClear.ClickEvent ]))
	dnAssert("the notes are cleared",oNoteList.Items.Count,0)
	dnAssert("the status after clearing",oStatus.Text,"Notes cleared")
