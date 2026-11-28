# the checks of 52_alignment_margins.ring: run with  ring 52_alignment_margins.ring --selftest

func selfTest

	oBox.HorizontalAlignment = "Left"
	oBox.VerticalAlignment = "Top"
	layout()
	dnAssert("left and top",oInfo.Text,"The box is at 0, 0 and 100 x 70")
	oBox.HorizontalAlignment = "Right"
	oBox.VerticalAlignment = "Bottom"
	layout()
	dnAssert("right: the left side",near(oBox.Bounds.X,200),True)
	dnAssert("bottom: the top side",near(oBox.Bounds.Y,230),True)
	oBox.HorizontalAlignment = "Center"
	oBox.VerticalAlignment = "Center"
	layout()
	dnAssert("centered: x",near(oBox.Bounds.X,100),True)
	dnAssert("centered: y",near(oBox.Bounds.Y,115),True)
	oBox.HorizontalAlignment = "Stretch"
	oBox.VerticalAlignment = "Stretch"
	layout()
	dnAssert("a stretched box is limited by its size",oBox.Bounds.Width,100)
	oMargin.Value = 20
	oBox.HorizontalAlignment = "Left"
	oBox.VerticalAlignment = "Top"
	layout()
	dnAssert("a margin moves the box",oInfo.Text,"The box is at 20, 20 and 100 x 70")
	oHorizontal.SelectedIndex = 1
	avPump()
	dnAssert("the combo box sets the alignment",oBox.HorizontalAlignment,"Center")

# two numbers that are the same up to the rounding of the layout
func near nA, nB

	return fabs(nA - nB) < 3
