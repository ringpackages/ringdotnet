# the checks of AgeCalculator.ring: run with  ring AgeCalculator.ring --selftest

func selfTest

	dnAssert("an age",flat(ageBetween(1990,5,20,2024,8,25)),"34,3,5")
	dnAssert("an age when the day of the month is smaller",flat(ageBetween(1990,5,20,2024,8,10)),"34,2,21")
	dnAssert("an age when the month is smaller",flat(ageBetween(1990,10,5,2024,3,5)),"33,5,0")
	dnAssert("a leap year",isLeap(2024) and not isLeap(1900) and isLeap(2000),True)
	dnAssert("february",daysInMonth(2024,2) + daysInMonth(2023,2),57)
	showAge(dnNew("System.DateTime",[2000,1,1]),dnNew("System.DateTime",[2024,1,1]))
	dnAssert("a birthday",oAge.Text,"24 years, 0 months, 0 days")
	dnAssert("the days lived",oDays.Text,"8766 days lived")
	dnAssert("a birthday today is no days away",oNext.Text,"0 days to the next birthday")
	showAge(dnNew("System.DateTime",[2000,6,15]),dnNew("System.DateTime",[2024,6,10]))
	dnAssert("five days to the birthday",oNext.Text,"5 days to the next birthday")
	oBirth.SelectedDate = dnNew("System.DateTime",[2000,2,29])
	avPump()
	dnAssert("a person born on the 29th of February has an age",substr(oAge.Text,"years") > 0,True)

# the three numbers of an age as a text
func flat aAge

	return "" + aAge[1] + "," + aAge[2] + "," + aAge[3]
