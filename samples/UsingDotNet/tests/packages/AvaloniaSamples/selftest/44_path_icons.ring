# the checks of 44_path_icons.ring: run with  ring 44_path_icons.ring --selftest

func selfTest

	dnAssert("three icons",len(aIcons),3)
	dnAssert("the geometry of an icon",aIcons[1].Data.Bounds.Width,40)
	dnAssert("the color of an icon",aIcons[1].Foreground.Color.B,171)
	dnAssert("the width of the star",aIcons[2].Data.Bounds.Width,46)
	avClick(oRow.Children.toList()[2])
	dnAssert("a click",oInfo.Text,"You clicked Star")
	dnAssert("the button holds the icon and the text",oRow.Children.toList()[1].Content.Children.Count,2)
