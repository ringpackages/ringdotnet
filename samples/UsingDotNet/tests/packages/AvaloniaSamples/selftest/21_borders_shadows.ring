# the checks of 21_borders_shadows.ring: run with  ring 21_borders_shadows.ring --selftest

func selfTest

	dnAssert("the border thickness",oCard.BorderThickness.Left,2)
	dnAssert("the corner radius",oCard.CornerRadius.TopLeft,12)
	dnAssert("the border color",oCard.BorderBrush.Color.B,171)
	dnAssert("one shadow",oCard.BoxShadow.Count,1)
	dnAssert("the offset of the shadow",oCard.BoxShadow.Item(0).OffsetY,6)
	dnAssert("the blur of the shadow",oCard.BoxShadow.Item(0).Blur,12)
	oRadius.Value = 30
	dnAssert("the slider changes the radius",oCard.CornerRadius.TopLeft,30)
	dnAssert("the text",oInfo.Text,"Radius: 30")
