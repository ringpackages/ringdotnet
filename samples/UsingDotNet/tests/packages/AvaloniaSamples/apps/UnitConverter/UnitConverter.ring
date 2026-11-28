# Unit converter: lengths, weights and volumes; choose the kind, the two units and type a value

load "../../avalonia.ring"
avUse()

# each kind has units with their size in the base unit of the kind (meters, grams, liters)
aKinds = [
	["Length",[["Meter",1],["Kilometer",1000],["Centimeter",0.01],["Mile",1609.344],["Foot",0.3048],["Inch",0.0254]]],
	["Weight",[["Gram",1],["Kilogram",1000],["Pound",453.59237],["Ounce",28.349523125]]],
	["Volume",[["Liter",1],["Milliliter",0.001],["Gallon (US)",3.785411784],["Cup (US)",0.2365882365]]]
]
lBusy = False

oWindow = avWindow("Unit converter",420,320)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oKind = new ComboBox()
for aKind in aKinds
	oKind.Items.Add(aKind[1])
next
oFrom = new ComboBox()
oTo = new ComboBox()
oValue = new NumericUpDown()
oValue {
	Minimum = -1000000
	Maximum = 1000000
	Value = 1
	FormatString = "0.######"
}
oResult = avText("")
oResult.FontSize = 20
oPanel {
	Children.Add(avText("Kind"))
	Children.Add(oKind)
	Children.Add(avText("From"))
	Children.Add(oFrom)
	Children.Add(avText("To"))
	Children.Add(oTo)
	Children.Add(avText("Value"))
	Children.Add(oValue)
	Children.Add(oResult)
}
oKind.setSelectionChangedEvent("kindChanged()")
oFrom.setSelectionChangedEvent("convert()")
oTo.setSelectionChangedEvent("convert()")
oValue.setValueChangedEvent("convert()")
oKind.SelectedIndex = 0

avRun(oWindow)

# --------------------------------------------------------------------------

# the units of the kind that is selected fill the two lists
func kindChanged

	if oKind.SelectedIndex < 0
		return
	ok
	lBusy = True
	oFrom.Items.Clear()
	oTo.Items.Clear()
	for aUnit in aKinds[oKind.SelectedIndex + 1][2]
		oFrom.Items.Add(aUnit[1])
		oTo.Items.Add(aUnit[1])
	next
	oFrom.SelectedIndex = 0
	oTo.SelectedIndex = 1
	lBusy = False
	convert()

# the size of a unit in the base unit of its kind
func sizeOf nKind, cUnit

	for aUnit in aKinds[nKind][2]
		if aUnit[1] = cUnit
			return aUnit[2]
		ok
	next
	return 1

func convertValue nKind, cFrom, cTo, nValue

	return nValue * sizeOf(nKind,cFrom) / sizeOf(nKind,cTo)

func convert

	if lBusy or oKind.SelectedIndex < 0 or oFrom.SelectedIndex < 0 or oTo.SelectedIndex < 0
		return
	ok
	nResult = convertValue(oKind.SelectedIndex + 1,oFrom.SelectedItem,oTo.SelectedItem,oValue.Value)
	decimals(6)
	cText = "" + nResult
	decimals(2)
	if substr(cText,".") > 0
		while right(cText,1) = "0"
			cText = left(cText,len(cText) - 1)
		end
		if right(cText,1) = "."
			cText = left(cText,len(cText) - 1)
		ok
	ok
	oResult.Text = "" + oValue.Value + " " + oFrom.SelectedItem + " = " + cText + " " + oTo.SelectedItem
