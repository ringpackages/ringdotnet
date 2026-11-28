# the checks of 13_numeric_updown.ring: run with  ring 13_numeric_updown.ring --selftest

func selfTest

	dnAssert("the start total",oTotal.Text,"Total: 9.50")
	oQuantity.Value = 4
	dnAssert("four items",oTotal.Text,"Total: 38")
	oPrice.Value = 2.5
	dnAssert("a new price",oTotal.Text,"Total: 10")
	dnAssert("the maximum of the quantity",oQuantity.Maximum,99)
	dnAssert("the minimum of the quantity",oQuantity.Minimum,1)
	dnAssert("the step of the price",oPrice.Increment,0.5)
