# Metronome: a tempo from 40 to 220 beats a minute, a light that moves with each beat and the beats of a bar (the first one is the accent)

load "../../avalonia.ring"
avUse()

nTempo = 100
nBeat = 0
nBeatsInBar = 4

oWindow = avWindow("Metronome",420,320)
oPanel = avStack(10,16)
oWindow.Content = oPanel
oTempo = new NumericUpDown()
oTempo {
	Minimum = 40
	Maximum = 220
	Value = 100
	setValueChangedEvent("tempoChanged()")
}
oSlider = new Slider()
oSlider {
	Minimum = 40
	Maximum = 220
	Value = 100
	setValueChangedEvent("sliderMoved()")
}
oLights = avRow(10)
oLights.HorizontalAlignment = "Center"
aLights = []
for nLight = 1 to nBeatsInBar
	oLight = new Ellipse()
	oLight.Width = 36
	oLight.Height = 36
	oLights.Children.Add(oLight)
	aLights + oLight
next
oInfo = avText("")
oInfo.HorizontalAlignment = "Center"
oStart = avButton("Start","startStop()")
oPanel {
	Children.Add(avText("Tempo (beats a minute)"))
	Children.Add(oTempo)
	Children.Add(oSlider)
	Children.Add(oLights)
	Children.Add(oInfo)
	Children.Add(oStart)
}
oTimer = new DispatcherTimer()
oTimer.setTickEvent("beat()")
tempoChanged()
showLights()

avRun(oWindow)

# --------------------------------------------------------------------------

# the milliseconds between two beats
func interval nBeatsAMinute

	return floor(60000 / nBeatsAMinute)

func tempoChanged

	if not isobject(oInfo)
		return
	ok
	nTempo = floor(oTempo.Value)
	oSlider.Value = nTempo
	oTimer.Interval = dnStatic("System.TimeSpan","FromMilliseconds",[interval(nTempo)])
	oInfo.Text = "" + nTempo + " beats a minute, a beat every " + interval(nTempo) + " ms"

func sliderMoved

	if isobject(oTempo) and floor(oSlider.Value) != floor(oTempo.Value)
		oTempo.Value = floor(oSlider.Value)
	ok

func showLights

	for nLight = 1 to nBeatsInBar
		if nLight = nBeat and nBeat = 1
			aLights[nLight].Fill = avBrush("#E63946")
		but nLight = nBeat
			aLights[nLight].Fill = avBrush("#2A9D8F")
		else
			aLights[nLight].Fill = avBrush("#DDDDDD")
		ok
	next

func beat

	nBeat++
	if nBeat > nBeatsInBar
		nBeat = 1
	ok
	showLights()

func startStop

	if oTimer.IsEnabled
		oTimer.Stop()
		oStart.Content = "Start"
		nBeat = 0
		showLights()
	else
		oTimer.Start()
		oStart.Content = "Stop"
	ok
