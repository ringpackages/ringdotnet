# the checks of BankAccount.ring: run with  ring BankAccount.ring --selftest

func selfTest

	dnAssert("the opening balance",oBalance.Text,"Balance: 100.00")
	oAmount.Value = 50
	deposit()
	dnAssert("a deposit",oBalance.Text,"Balance: 150.00")
	oAmount.Value = 30.5
	withdraw()
	dnAssert("a withdrawal",oBalance.Text,"Balance: 119.50")
	dnAssert("the message",oMessage.Text,"Withdrew 30.50")
	oAmount.Value = 500
	withdraw()
	dnAssert("a withdrawal of more than the balance is refused",substr(oMessage.Text,"Refused") > 0,True)
	dnAssert("the balance did not change",oBalance.Text,"Balance: 119.50")
	dnAssert("three entries in the history",oList.Items.Count,3)
	oFilter.SelectedIndex = 1
	avPump()
	dnAssert("only the deposits",oList.Items.Count,2)
	oFilter.SelectedIndex = 2
	avPump()
	dnAssert("only the withdrawals",oList.Items.Count,1)
	dnAssert("the line of a withdrawal",oList.Items.toList()[1],"Withdrawal: -30.50")
	avClick(oRow.Children.toList()[1])
	dnAssert("the button deposits",len(aHistory),4)
	dnAssert("the formatting of money",money(5) + "," + money(-0.5) + "," + money(1234.567),"5.00,-0.50,1234.57")
