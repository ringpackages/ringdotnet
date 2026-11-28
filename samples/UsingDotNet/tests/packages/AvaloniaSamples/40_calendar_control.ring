# A calendar control: the selected date and the month that is shown; the program counts the weekdays of the month

load "avalonia.ring"
avUse()

oWindow = avWindow("Calendar",420,420)
oDock = new DockPanel()
oWindow.Content = oDock
oInfo = avText("")
oInfo.Margin = avThickness(10)
oDock.SetDock(oInfo,"Bottom")
oCalendar = new ControlsCalendar()
oCalendar.setSelectedDatesChangedEvent("changed()")
oDock {
	Children.Add(oInfo)
	Children.Add(oCalendar)
}
oCalendar.SelectedDate = dnNew("System.DateTime",[2024,3,15])

avRun(oWindow)

# --------------------------------------------------------------------------

# the number of days of a month that are not Saturday or Sunday
func weekdaysOf nYear, nMonth

	nDays = dnStatic("System.DateTime","DaysInMonth",[nYear,nMonth])
	nWeekdays = 0
	for nDay = 1 to nDays
		cName = "" + dnNew("System.DateTime",[nYear,nMonth,nDay]).DayOfWeek
		if cName != "Saturday" and cName != "Sunday"
			nWeekdays++
		ok
	next
	return nWeekdays

func changed

	oDate = oCalendar.SelectedDate
	if oDate.isNull()
		oInfo.Text = "Select a day"
	else
		oInfo.Text = "" + oDate.DayOfWeek + " " + oDate.Day + "/" + oDate.Month + "/" + oDate.Year + ", " + weekdaysOf(oDate.Year,oDate.Month) + " weekdays in the month"
	ok
