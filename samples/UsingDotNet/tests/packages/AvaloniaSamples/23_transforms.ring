# Transforms: a rectangle is rotated, scaled and skewed with sliders (RenderTransform and a TransformGroup)

load "avalonia.ring"
avUse()

oWindow = avWindow("Transforms",460,380)
oDock = new DockPanel()
oWindow.Content = oDock
oControls = avStack(4,10)
oDock.SetDock(oControls,"Bottom")
oRotate = new RotateTransform()
oScale = new ScaleTransform()
oSkew = new SkewTransform()
oGroup = new TransformGroup()
oGroup.Children.Add(oScale)
oGroup.Children.Add(oSkew)
oGroup.Children.Add(oRotate)

oAngle = slider("Angle",-180,180,0)
oSize = slider("Scale in percent",20,200,100)
oSlant = slider("Skew",-45,45,0)
oInfo = avText("")
oControls.Children.Add(oInfo)

oBox = new Border()
oBox {
	Width = 120
	Height = 80
	Background = avBrush("#2E86AB")
	CornerRadius = (new CornerRadius).Parse("8")
	HorizontalAlignment = "Center"
	VerticalAlignment = "Center"
	RenderTransformOrigin = (new RelativePoint).Parse("50%,50%")
	RenderTransform = oGroup
}
oBox.Child = avText("Ring")
oDock {
	Children.Add(oControls)
	Children.Add(oBox)
}
changed()

avRun(oWindow)

# --------------------------------------------------------------------------

# a labeled slider in the panel of the controls
func slider cName, nMinimum, nMaximum, nValue

	oSlider = new Slider()
	oSlider {
		Minimum = nMinimum
		Maximum = nMaximum
		Value = nValue
		setValueChangedEvent("changed()")
	}
	oControls.Children.Add(avText(cName))
	oControls.Children.Add(oSlider)
	return oSlider

func changed

	oRotate.Angle = oAngle.Value
	oScale.ScaleX = oSize.Value / 100
	oScale.ScaleY = oSize.Value / 100
	oSkew.AngleX = oSlant.Value
	oInfo.Text = "Angle " + floor(oAngle.Value) + ", scale " + floor(oSize.Value) + " %, skew " + floor(oSlant.Value)
