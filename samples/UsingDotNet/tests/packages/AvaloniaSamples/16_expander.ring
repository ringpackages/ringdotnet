# Expanders: sections that open and close (the Expanded and Collapsed events)

load "avalonia.ring"
avUse()

oWindow = avWindow("Expanders",380,320)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oStatus = avText("Nothing opened yet")
oAbout = section("About","Avalonia is a cross platform GUI library.")
oLicense = section("License","MIT")
oContact = section("Contact","Ask the Ring community.")
oAbout.IsExpanded = True
oPanel {
	Children.Add(oAbout)
	Children.Add(oLicense)
	Children.Add(oContact)
	Children.Add(avButton("Collapse all","collapseAll()"))
	Children.Add(oStatus)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func section cHeader, cText

	oSection = new Expander()
	oSection {
		Header = cHeader
		Content = avText(cText)
		setExpandedEvent("opened()")
		setCollapsedEvent("closed()")
	}
	return oSection

func opened

	oStatus.Text = "Open sections: " + openCount()

func closed

	oStatus.Text = "Open sections: " + openCount()

func openCount

	nOpen = 0
	for oOne in [oAbout,oLicense,oContact]
		if oOne.IsExpanded
			nOpen++
		ok
	next
	return nOpen

func collapseAll

	oAbout.IsExpanded = False
	oLicense.IsExpanded = False
	oContact.IsExpanded = False
