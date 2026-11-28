# the checks of 28_rich_text.ring: run with  ring 28_rich_text.ring --selftest

func selfTest

	dnAssert("nine inlines (eight runs and a line break)",oText.Inlines.Count,9)
	oRuns = oText.Inlines.toList()
	dnAssert("the second run is bold",oRuns[2].FontWeight,"Bold")
	dnAssert("the fourth run is italic",oRuns[4].FontStyle,"Italic")
	dnAssert("the text of a run",oRuns[2].Text,"bold text")
	dnAssert("the red run",oRuns[8].Foreground.Color.R,255)
	dnAssert("the big run",oRuns[9].FontSize,30)
