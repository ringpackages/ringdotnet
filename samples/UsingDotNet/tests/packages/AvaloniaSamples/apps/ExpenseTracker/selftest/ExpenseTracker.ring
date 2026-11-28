# the checks of ExpenseTracker.ring: run with  ring ExpenseTracker.ring --selftest

func selfTest

	dnAssert("no expenses at first",oTotal.Text,"Total: 0.00")
	avClick(oRowAdd.Children.toList()[3])
	dnAssert("an expense needs a description",oMessage.Text,"Say what it was")
	add("Lunch",12.5,0)
	add("Bus",3,1)
	add("Dinner",37.5,0)
	add("Movie",20,3)
	dnAssert("four expenses",oList.Items.Count,4)
	dnAssert("the total",oTotal.Text,"Total: 73.00")
	dnAssert("the food total",aTexts[1].Text,"Food: 50.00")
	dnAssert("the share of the food",floor(aBars[1].Value),68)
	dnAssert("an empty category",aTexts[3].Text,"Home: 0.00")
	dnAssert("the line of an expense",oList.Items.toList()[2],"Bus (Transport): 3.00")
	avClick(oRowAdd.Children.toList()[4])
	dnAssert("the last expense was removed",oList.Items.Count,3)
	dnAssert("the total follows",oTotal.Text,"Total: 53.00")
	dnAssert("the total of a category function",totalOf(1),50)

# add an expense through the controls of the window
func add cText, nAmount, nCategory

	oDescription.Text = cText
	oAmount.Value = nAmount
	oCategory.SelectedIndex = nCategory
	avClick(oRowAdd.Children.toList()[3])
