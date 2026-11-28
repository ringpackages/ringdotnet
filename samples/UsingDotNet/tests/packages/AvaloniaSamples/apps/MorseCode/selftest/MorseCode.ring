# the checks of MorseCode.ring: run with  ring MorseCode.ring --selftest

func selfTest

	dnAssert("SOS",toMorse("SOS"),"... --- ...")
	dnAssert("a word apart",toMorse("A B"),".- / -...")
	dnAssert("lower case",toMorse("ring"),".-. .. -. --.")
	dnAssert("numbers",toMorse("2024"),"..--- ----- ..--- ....-")
	dnAssert("back to text",fromMorse("... --- ..."),"SOS")
	dnAssert("words back to text",fromMorse(".- / -..."),"A B")
	dnAssert("an unknown code",fromMorse("........"),"?")
	oText.Text = "hi"
	avPump()
	dnAssert("the morse box follows the text",oMorse.Text,".... ..")
	oMorse.Text = "-. ---"
	avPump()
	dnAssert("the text box follows the morse",oText.Text,"NO")
	# the signal of E (one dot) is one step on and one off
	dnAssert("the signal of a dot",len(signalOf(".")),2)
	dnAssert("the signal of a dash",len(signalOf("-")),4)
	dnAssert("the signal of a dash is on for three steps",signalOf("-")[3],1)
	oMorse.Text = "."
	avPump()
	play()
	oTimer.Stop()
	stepLight()
	dnAssert("the light is on in the first step",aSignal[1],1)
	# every letter and digit goes there and back
	nBad = 0
	for nAt = 1 to len(aLetters) step 2
		if fromMorse(toMorse(aLetters[nAt])) != aLetters[nAt]
			nBad++
		ok
	next
	dnAssert("every sign goes there and back",nBad,0)
