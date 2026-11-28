# A date picker (CalendarDatePicker): the days to a date and the weekday of a date

load "avalonia.ring"
avUse()

oWindow = avWindow("Dates",380,230)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oPicker = new CalendarDatePicker()
oPicker.setSelectedDateChangedEvent("picked()")
oDay = avText("Pick a date")
oDays = avText("")
oPanel {
	Children.Add(avText("Date"))
	Children.Add(oPicker)
	Children.Add(oDay)
	Children.Add(oDays)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func picked

	oDate = oPicker.SelectedDate
	if oDate.isNull()
		oDay.Text = "Pick a date"
		oDays.Text = ""
		return
	ok
	oDay.Text = "" + oDate.DayOfWeek + ", " + oDate.Day + "/" + oDate.Month + "/" + oDate.Year
	nDays = floor(oDate.Subtract(dnStatic("System.DateTime","get_Today",[])).TotalDays)
	if nDays > 0
		oDays.Text = "" + nDays + " days from today"
	but nDays < 0
		oDays.Text = "" + (-nDays) + " days ago"
	else
		oDays.Text = "today"
	ok
