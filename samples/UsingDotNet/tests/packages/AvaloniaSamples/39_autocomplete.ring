# An auto complete box: the text is completed from a list of items that a .NET list holds

load "avalonia.ring"
avUse()

oWindow = avWindow("Auto complete",400,220)
oPanel = avStack(8,16)
oWindow.Content = oPanel
aCountryNames = ["Argentina","Australia","Austria","Belgium","Brazil","Canada","Chile","China","Egypt","Estonia","France","Germany","Greece","India","Italy","Japan"]
oCountries = dnNewGeneric("System.Collections.Generic.List",["System.String"],[])
for cName in aCountryNames
	oCountries.callMethod("Add",[cName])
next
oBox = new AutoCompleteBox()
oBox {
	ItemsSource = oCountries
	MinimumPrefixLength = 1
	Watermark = "Type a country"
}
oInfo = avText("")
oPanel {
	Children.Add(avText("Country"))
	Children.Add(oBox)
	Children.Add(avButton("Count the matches","typed()"))
	Children.Add(oInfo)
}

avRun(oWindow)

# --------------------------------------------------------------------------

func typed

	cText = oBox.Text
	if isstring(cText) and cText != ""
		nMatches = 0
		for cName in aCountryNames
			if left(lower(cName),len(cText)) = lower(cText)
				nMatches++
			ok
		next
		oInfo.Text = "" + nMatches + " countries start with " + cText
	else
		oInfo.Text = ""
	ok
