# the checks of ShoppingCart.ring: run with  ring ShoppingCart.ring --selftest

func selfTest

	dnAssert("an empty cart",oTotal.Text,"Total: 0.00")
	oProducts.SelectedIndex = 0
	oQuantity.Value = 2
	addToCart()
	dnAssert("a line in the cart",oCartList.Items.toList()[1],"2 x Notebook  9.00")
	dnAssert("the subtotal",oSubtotal.Text,"Subtotal: 9.00")
	oQuantity.Value = 1
	addToCart()
	dnAssert("the same product adds to the quantity",oCartList.Items.toList()[1],"3 x Notebook  13.50")
	oProducts.SelectedIndex = 2
	addToCart()
	dnAssert("two lines",oCartList.Items.Count,2)
	dnAssert("the subtotal of the cart",oSubtotal.Text,"Subtotal: 53.40")
	dnAssert("a discount of ten percent from 50",oDiscount.Text,"Discount: -5.34")
	dnAssert("the tax",oTax.Text,"Tax (14 %): 6.73")
	dnAssert("the total",oTotal.Text,"Total: 54.79")
	oCartList.SelectedIndex = 1
	oQuantity.Value = 2
	setQuantity()
	dnAssert("a quantity was set",aCart[2][2],2)
	oCartList.SelectedIndex = 0
	removeFromCart()
	dnAssert("a line was removed",oCartList.Items.Count,1)
	dnAssert("no discount below 50",discountOf(40),0)
	dnAssert("the discount at 100",discountOf(100),10)
