# the checks of 23_transforms.ring: run with  ring 23_transforms.ring --selftest

func selfTest

	dnAssert("the start text",oInfo.Text,"Angle 0, scale 100 %, skew 0")
	oAngle.Value = 90
	dnAssert("the rotation",oRotate.Angle,90)
	oSize.Value = 50
	dnAssert("the scale",oScale.ScaleX,0.5)
	oSlant.Value = 20
	dnAssert("the skew",oSkew.AngleX,20)
	dnAssert("three transforms in the group",oGroup.Children.Count,3)
	# the matrix of the group: a rotation of 90 degrees and a scale of 0.5 turn the point 10,0 to 0,5
	oPoint = oBox.RenderTransform.Value
	dnAssert("the group has a matrix",oPoint.IsIdentity,False)
	dnAssert("the text",oInfo.Text,"Angle 90, scale 50 %, skew 20")
	oAngle.Value = 0
	oSize.Value = 100
	oSlant.Value = 0
	dnAssert("back to the identity",oBox.RenderTransform.Value.IsIdentity,True)
