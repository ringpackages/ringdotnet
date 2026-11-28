# the checks of Slideshow.ring: run with  ring Slideshow.ring --selftest

func selfTest

	dnAssert("the first slide",oTitle.Text,"Welcome")
	dnAssert("the color of the slide",oSlideView.Background.Color.B,171)
	nextSlide()
	dnAssert("the second slide",oTitle.Text,"Objects")
	dnAssert("the dot moved",aDots[2].Fill.Color.R,51)
	dnAssert("the old dot is light",aDots[1].Fill.Color.R,204)
	previousSlide()
	previousSlide()
	dnAssert("before the first comes the last",oTitle.Text,"Thank you")
	nextSlide()
	dnAssert("after the last comes the first",oTitle.Text,"Welcome")
	avClick(oPlay)
	dnAssert("play starts the timer",oTimer.IsEnabled,True)
	dnAssert("the button says Pause",oPlay.Content,"Pause")
	avClick(oPlay)
	dnAssert("pause stops the timer",oTimer.IsEnabled,False)
	avClick(oBar.Children.toList()[3])
	dnAssert("the button goes to the next slide",oTitle.Text,"Objects")
