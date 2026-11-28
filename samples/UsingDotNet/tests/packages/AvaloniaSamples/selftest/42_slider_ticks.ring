# the checks of 42_slider_ticks.ring: run with  ring 42_slider_ticks.ring --selftest

func selfTest

	oSnap.Value = 34
	dnAssert("the nearest tick of 34",oSnapText.Text,"Nearest tick: 30")
	oSnap.Value = 47
	dnAssert("the nearest tick of 47",oSnapText.Text,"Nearest tick: 50")
	dnAssert("the slider keeps its own value",oSnap.Value,47)
	dnAssert("the function",nearestTick(5) + nearestTick(14) + nearestTick(95),120)
	oFree.Value = 0.333
	dnAssert("a free slider keeps the value",oFree.Value,0.333)
	dnAssert("the text of the free slider",oFreeText.Text,"Value: 0.33")
	dnAssert("the vertical slider",oVertical.Orientation,"Vertical")
	dnAssert("the vertical value",oVertical.Value,20)
	oVertical.Value = 99
	dnAssert("a value above the maximum is cut",oVertical.Value,50)
	dnAssert("the tick frequency",oSnap.TickFrequency,10)
