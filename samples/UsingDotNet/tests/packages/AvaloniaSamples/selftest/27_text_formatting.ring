# the checks of 27_text_formatting.ring: run with  ring 27_text_formatting.ring --selftest

func selfTest

	dnAssert("the start size",oText.FontSize,16)
	dnAssert("the text wraps",oText.TextWrapping,"Wrap")
	oSize.Value = 30
	dnAssert("a bigger size",oText.FontSize,30)
	oBold.IsChecked = True
	oItalic.IsChecked = True
	dnAssert("bold",oText.FontWeight,"Bold")
	dnAssert("italic",oText.FontStyle,"Italic")
	oWrap.IsChecked = False
	dnAssert("no wrapping",oText.TextWrapping,"NoWrap")
	oAlign.SelectedIndex = 1
	avPump()
	dnAssert("centered",oText.TextAlignment,"Center")
	oAlign.SelectedItem = "Justify"
	avPump()
	dnAssert("justified",oText.TextAlignment,"Justify")
	# a longer text needs a higher block when it wraps
	oWrap.IsChecked = True
	oText.Measure((new Size).@New([ :width = 200, :height = 1000 ]))
	nWrapped = oText.DesiredSize.Height
	oWrap.IsChecked = False
	oText.Measure((new Size).@New([ :width = 200, :height = 1000 ]))
	dnAssert("wrapped text is higher than text on one line",nWrapped > oText.DesiredSize.Height,True)
