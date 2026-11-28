# the checks of 43_progress_bars.ring: run with  ring 43_progress_bars.ring --selftest

func selfTest

	dnAssert("the start value",oBar.Value,20)
	advance(10)
	dnAssert("ten more",oBar.Value,30)
	dnAssert("the vertical bar follows",oVertical.Value,30)
	advance(500)
	dnAssert("the bar stops at the maximum",oBar.Value,100)
	advance(-500)
	dnAssert("the bar stops at the minimum",oBar.Value,0)
	dnAssert("the busy bar is indeterminate",oBusy.IsIndeterminate,True)
	avClick(oRow.Children.toList()[3])
	dnAssert("the busy bar is not indeterminate now",oBusy.IsIndeterminate,False)
	dnAssert("the text format",oBar.ProgressTextFormat,"{1:0}%")
	dnAssert("the vertical orientation",oVertical.Orientation,"Vertical")
	dnAssert("the percentage of the value",oBar.Percentage,0)
