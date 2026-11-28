# A shopping cart: products with prices; add them to the cart, change the quantity, remove them; the subtotal, a discount and the tax give the total

load "../../avalonia.ring"
avUse()

aProducts = [["Notebook",4.5],["Pen",1.25],["Backpack",39.9],["Lamp",18],["Mug",7.75]]
aCart = []          # [product number, quantity]
nTaxPercent = 14

oWindow = avWindow("Shopping cart",560,460)
oDock = new DockPanel()
oDock.Margin = avThickness(12)
oWindow.Content = oDock
oProducts = new ListBox()
oProducts.Width = 190
for aProduct in aProducts
	oProducts.Items.Add(aProduct[1] + "  " + money(aProduct[2]))
next
oDock.SetDock(oProducts,"Left")
oRight = avStack(8,10)
oCartList = new ListBox()
oCartList.Height = 160
oQuantity = new NumericUpDown()
oQuantity {
	Minimum = 1
	Maximum = 99
	Value = 1
}
oButtons = avRow(6)
oButtons {
	Children.Add(avButton("Add to cart","addToCart()"))
	Children.Add(avButton("Set quantity","setQuantity()"))
	Children.Add(avButton("Remove","removeFromCart()"))
}
oSubtotal = avText("")
oDiscount = avText("")
oTax = avText("")
oTotal = avText("")
oTotal.FontSize = 20
oRight {
	Children.Add(avText("Quantity"))
	Children.Add(oQuantity)
	Children.Add(oButtons)
	Children.Add(oCartList)
	Children.Add(oSubtotal)
	Children.Add(oDiscount)
	Children.Add(oTax)
	Children.Add(oTotal)
}
oDock {
	Children.Add(oProducts)
	Children.Add(oRight)
}
showCart()

avRun(oWindow)

# --------------------------------------------------------------------------

func money nValue

	nCents = floor(nValue * 100 + 0.5)
	nRest = nCents % 100
	cRest = "" + nRest
	if nRest < 10
		cRest = "0" + nRest
	ok
	return "" + floor(nCents / 100) + "." + cRest

func cartIndexOf nProduct

	for nLine = 1 to len(aCart)
		if aCart[nLine][1] = nProduct
			return nLine
		ok
	next
	return 0

func addToCart

	nProduct = oProducts.SelectedIndex + 1
	if nProduct < 1
		return
	ok
	nLine = cartIndexOf(nProduct)
	if nLine > 0
		aCart[nLine][2] += floor(oQuantity.Value)
	else
		aCart + [nProduct,floor(oQuantity.Value)]
	ok
	showCart()

func setQuantity

	nLine = oCartList.SelectedIndex + 1
	if nLine >= 1 and nLine <= len(aCart)
		aCart[nLine][2] = floor(oQuantity.Value)
		showCart()
	ok

func removeFromCart

	nLine = oCartList.SelectedIndex + 1
	if nLine >= 1 and nLine <= len(aCart)
		del(aCart,nLine)
		showCart()
	ok

func subtotal

	nSum = 0
	for aLine in aCart
		nSum += aProducts[aLine[1]][2] * aLine[2]
	next
	return nSum

# 10 percent off for a subtotal of 50 or more
func discountOf nSubtotal

	if nSubtotal >= 50
		return nSubtotal / 10
	ok
	return 0

func showCart

	oCartList.Items.Clear()
	for aLine in aCart
		oCartList.Items.Add("" + aLine[2] + " x " + aProducts[aLine[1]][1] + "  " + money(aProducts[aLine[1]][2] * aLine[2]))
	next
	nSubtotal = subtotal()
	nDiscount = discountOf(nSubtotal)
	nTax = (nSubtotal - nDiscount) * nTaxPercent / 100
	oSubtotal.Text = "Subtotal: " + money(nSubtotal)
	oDiscount.Text = "Discount: -" + money(nDiscount)
	oTax.Text = "Tax (" + nTaxPercent + " %): " + money(nTax)
	oTotal.Text = "Total: " + money(nSubtotal - nDiscount + nTax)
