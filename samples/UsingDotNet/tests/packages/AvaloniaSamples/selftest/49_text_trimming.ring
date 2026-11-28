# the checks of 49_text_trimming.ring: run with  ring 49_text_trimming.ring --selftest

func selfTest

	dnAssert("the start width",oWrapped.Width,260)
	measure(oWrapped)
	nHigh = oWrapped.DesiredSize.Height
	measure(oTrimmed)
	nOne = oTrimmed.DesiredSize.Height
	measure(oLimited)
	nTwo = oLimited.DesiredSize.Height
	dnAssert("wrapped text needs more lines than trimmed text",nHigh > nOne,True)
	dnAssert("trimmed text has one line",nOne < nTwo,True)
	dnAssert("the limit of two lines is lower than all the lines",nTwo <= nHigh,True)
	oWidth.Value = 120
	dnAssert("a narrow width",oWidthText.Text,"Width: 120")
	measure(oWrapped)
	dnAssert("narrower text is higher",oWrapped.DesiredSize.Height > nHigh,True)
	dnAssert("the trimming",oTrimmed.TextTrimming.ToString(),"CharacterEllipsis")
	dnAssert("the lines",oLimited.MaxLines,2)

func measure oText

	oText.Measure((new Size).@New([ :width = 1000, :height = 1000 ]))
