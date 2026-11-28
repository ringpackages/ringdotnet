# the checks of 31_viewbox.ring: run with  ring 31_viewbox.ring --selftest

func selfTest

	oBox.Measure((new Size).@New([ :width = 400, :height = 200 ]))
	oBox.Arrange((new Rect).Parse("0,0,400,200"))
	dnAssert("uniform: the content keeps its own size inside the viewbox",oContent.Bounds.Width,100)
	dnAssert("the viewbox scales it to the space (the ratio of the content is kept)",fabs(oBox.DesiredSize.Width - 2 * oBox.DesiredSize.Height) < 4,True)
	oChoice.SelectedItem = "None"
	avPump()
	dnAssert("no stretch",oBox.Stretch,"None")
	oBox.Measure((new Size).@New([ :width = 400, :height = 200 ]))
	dnAssert("no stretch: the size of the content",oBox.DesiredSize.Width,100)
	oChoice.SelectedItem = "Fill"
	avPump()
	oBox.Measure((new Size).@New([ :width = 400, :height = 200 ]))
	dnAssert("fill: the whole width",oBox.DesiredSize.Width,400)
	dnAssert("fill: the whole height",oBox.DesiredSize.Height,200)
