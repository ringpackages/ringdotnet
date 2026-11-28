# the checks of 40_calendar_control.ring: run with  ring 40_calendar_control.ring --selftest

func selfTest

	avPump()
	dnAssert("the selected day",oInfo.Text,"Friday 15/3/2024, 21 weekdays in the month")
	oCalendar.SelectedDate = dnNew("System.DateTime",[2024,2,29])
	avPump()
	dnAssert("a leap day",oInfo.Text,"Thursday 29/2/2024, 21 weekdays in the month")
	dnAssert("weekdays of a month",weekdaysOf(2023,2),20)
	dnAssert("weekdays of another month",weekdaysOf(2024,6),20)
	dnAssert("the selection mode",oCalendar.SelectionMode,"SingleDate")
