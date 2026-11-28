# the checks of Metronome.ring: run with  ring Metronome.ring --selftest

func selfTest

	dnAssert("the interval of 120 beats",interval(120),500)
	dnAssert("the interval of 60 beats",interval(60),1000)
	dnAssert("the start text",oInfo.Text,"100 beats a minute, a beat every 600 ms")
	oTempo.Value = 150
	dnAssert("the slider follows the tempo",oSlider.Value,150)
	dnAssert("the interval of the timer",oTimer.Interval.TotalMilliseconds,400)
	oSlider.Value = 60
	dnAssert("the tempo follows the slider",oTempo.Value,60)
	dnAssert("the text follows",oInfo.Text,"60 beats a minute, a beat every 1000 ms")
	beat()
	dnAssert("the first beat is the accent",aLights[1].Fill.Color.R,230)
	beat()
	dnAssert("the second beat",aLights[2].Fill.Color.G,157)
	dnAssert("the first light is off again",aLights[1].Fill.Color.R,221)
	beat()
	beat()
	beat()
	dnAssert("after the fourth beat comes the first",aLights[1].Fill.Color.R,230)
	avClick(oStart)
	dnAssert("start",oTimer.IsEnabled,True)
	avClick(oStart)
	dnAssert("stop",oTimer.IsEnabled,False)
