# the checks of LoanCalculator.ring: run with  ring LoanCalculator.ring --selftest

func selfTest

	dnAssert("the payment of 200000 at 5 percent for 20 years",oPayment.Text,"Payment: 1319.91 a month")
	dnAssert("the total",oTotal.Text,"Total paid: 316778.75")
	dnAssert("twelve rows in the table",oTable.Items.Count,12)
	oRate.Value = 0
	dnAssert("a loan without interest",oPayment.Text,"Payment: 833.33 a month")
	dnAssert("no interest to pay",oInterest.Text,"Interest: 0")
	oRate.Value = 6
	oYears.Value = 10
	oAmount.Value = 100000
	dnAssert("another loan",oPayment.Text,"Payment: 1110.21 a month")
	dnAssert("the interest of the other loan",oInterest.Text,"Interest: 33224.60")
	dnAssert("the formula",floor(monthlyPayment(1000,12,1) * 100 + 0.5) / 100,88.85)
