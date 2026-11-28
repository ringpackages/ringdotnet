# the checks of 15_date_picker.ring: run with  ring 15_date_picker.ring --selftest

func selfTest

	oPicker.SelectedDate = dnNew("System.DateTime",[2024,3,10])
	avPump()
	dnAssert("the day of the week",oDay.Text,"Sunday, 10/3/2024")
	dnAssert("a date in the past",substr(oDays.Text,"days ago") > 0,True)
	oPicker.SelectedDate = dnStatic("System.DateTime","get_Today",[]).AddDays(5)
	avPump()
	dnAssert("a date in the future",oDays.Text,"5 days from today")
	oPicker.SelectedDate = dnStatic("System.DateTime","get_Today",[])
	avPump()
	dnAssert("today",oDays.Text,"today")
