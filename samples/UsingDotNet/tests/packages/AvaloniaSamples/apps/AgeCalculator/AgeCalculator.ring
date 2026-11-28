# Age calculator: the date of birth gives the age in years, months and days, the days lived and the days to the next birthday

load "../../avalonia.ring"
avUse()

oWindow = avWindow("Age calculator",400,300)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oBirth = new CalendarDatePicker()
oBirth.setSelectedDateChangedEvent("picked()")
oAge = avText("Pick a date of birth")
oAge.FontSize = 20
oDays = avText("")
oNext = avText("")
oPanel {
	Children.Add(avText("Date of birth"))
	Children.Add(oBirth)
	Children.Add(oAge)
	Children.Add(oDays)
	Children.Add(oNext)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func isLeap nYear

	return (nYear % 4 = 0 and nYear % 100 != 0) or nYear % 400 = 0

func daysInMonth nYear, nMonth

	aDays = [31,28,31,30,31,30,31,31,30,31,30,31]
	if nMonth = 2 and isLeap(nYear)
		return 29
	ok
	return aDays[nMonth]

# the age between two dates [years, months, days]
func ageBetween nYear1, nMonth1, nDay1, nYear2, nMonth2, nDay2

	nYears = nYear2 - nYear1
	nMonths = nMonth2 - nMonth1
	nDays = nDay2 - nDay1
	if nDays < 0
		nMonths--
		nPreviousMonth = nMonth2 - 1
		nPreviousYear = nYear2
		if nPreviousMonth = 0
			nPreviousMonth = 12
			nPreviousYear--
		ok
		nDays += daysInMonth(nPreviousYear,nPreviousMonth)
	ok
	if nMonths < 0
		nYears--
		nMonths += 12
	ok
	return [nYears,nMonths,nDays]

# show the age at a date
func showAge oBirthDate, oToday

	aAge = ageBetween(oBirthDate.Year,oBirthDate.Month,oBirthDate.Day,oToday.Year,oToday.Month,oToday.Day)
	oAge.Text = "" + aAge[1] + " years, " + aAge[2] + " months, " + aAge[3] + " days"
	nLived = floor(oToday.Subtract(oBirthDate).TotalDays)
	oDays.Text = "" + nLived + " days lived"
	oBirthday = dnNew("System.DateTime",[oToday.Year,oBirthDate.Month,min(oBirthDate.Day,daysInMonth(oToday.Year,oBirthDate.Month))])
	if oBirthday.CompareTo(oToday) < 0
		oBirthday = dnNew("System.DateTime",[oToday.Year + 1,oBirthDate.Month,min(oBirthDate.Day,daysInMonth(oToday.Year + 1,oBirthDate.Month))])
	ok
	oNext.Text = "" + floor(oBirthday.Subtract(oToday).TotalDays) + " days to the next birthday"

func picked

	oDate = oBirth.SelectedDate
	if not oDate.isNull()
		showAge(oDate,dnStatic("System.DateTime","get_Today",[]))
	ok
