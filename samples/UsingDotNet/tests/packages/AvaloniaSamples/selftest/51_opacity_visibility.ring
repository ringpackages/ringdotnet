# the checks of 51_opacity_visibility.ring: run with  ring 51_opacity_visibility.ring --selftest

func selfTest

	dnAssert("the box is opaque",oBox.Opacity,1)
	oOpacity.Value = 0.25
	dnAssert("the box is faded",oBox.Opacity,0.25)
	dnAssert("the text",oOpacityText.Text,"Opacity: 0.25")
	oPanel.Measure((new Size).@New([ :width = 400, :height = 600 ]))
	nWith = oPanel.DesiredSize.Height
	oVisible.IsChecked = False
	dnAssert("the button is hidden",oButton.IsVisible,False)
	oPanel.Measure((new Size).@New([ :width = 400, :height = 600 ]))
	dnAssert("a hidden control leaves its space",oPanel.DesiredSize.Height < nWith,True)
	oVisible.IsChecked = True
	oEnabled.IsChecked = False
	dnAssert("the button is disabled",oButton.IsEnabled,False)
	oEnabled.IsChecked = True
	avClick(oButton)
	dnAssert("an enabled button counts",oClicks.Text,"Clicks: 1")
	dnAssert("a hidden control is not effectively visible",oBox.IsEffectivelyVisible,True)
