# Toggle switches: a settings panel; each switch has a text for each state

load "avalonia.ring"
avUse()

oWindow = avWindow("Settings",360,260)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oWifi = makeSwitch("Wi-Fi")
oBluetooth = makeSwitch("Bluetooth")
oAirplane = makeSwitch("Airplane mode")
oStatus = avText("")
lBusy = False
oPanel {
	Children.Add(oWifi)
	Children.Add(oBluetooth)
	Children.Add(oAirplane)
	Children.Add(oStatus)
}
changed()

avRun(oWindow)

# --------------------------------------------------------------------------

func makeSwitch cName

	oSwitch = new ToggleSwitch()
	oSwitch {
		Content = cName
		OnContent = cName + ": on"
		OffContent = cName + ": off"
		setIsCheckedChangedEvent("changed()")
	}
	return oSwitch

# the airplane mode turns the other switches off
func changed

	if lBusy
		return
	ok
	lBusy = True
	if oAirplane.IsChecked
		oWifi.IsChecked = False
		oBluetooth.IsChecked = False
		oWifi.IsEnabled = False
		oBluetooth.IsEnabled = False
	else
		oWifi.IsEnabled = True
		oBluetooth.IsEnabled = True
	ok
	nOn = 0
	for oOne in [oWifi,oBluetooth,oAirplane]
		if oOne.IsChecked
			nOn++
		ok
	next
	oStatus.Text = "" + nOn + " of 3 switches are on"
	lBusy = False
