# Gradients: a linear gradient and a radial gradient; the stops are a list that the program changes

load "avalonia.ring"
avUse()

oWindow = avWindow("Gradients",440,260)
oPanel = avRow(16)
oPanel.Margin = avThickness(16)
oWindow.Content = oPanel

oLinear = new LinearGradientBrush()
oLinear.StartPoint = (new RelativePoint).Parse("0%,0%")
oLinear.EndPoint = (new RelativePoint).Parse("100%,100%")
addStop(oLinear,"#FF6B6B",0)
addStop(oLinear,"#FFD93D",0.5)
addStop(oLinear,"#6BCB77",1)
oFirst = new Rectangle()
oFirst {
	Width = 180
	Height = 180
	Fill = oLinear
}

oRadial = new RadialGradientBrush()
addStop(oRadial,"White",0)
addStop(oRadial,"#4D96FF",0.6)
addStop(oRadial,"#1B3A57",1)
oSecond = new Ellipse()
oSecond {
	Width = 180
	Height = 180
	Fill = oRadial
}
oPanel {
	Children.Add(oFirst)
	Children.Add(oSecond)
}

avRun(oWindow)

# --------------------------------------------------------------------------

# a stop of a gradient: a color at an offset from 0 to 1
func addStop oBrush, cColor, nOffset

	oStop = (new GradientStop).@New([ :color = (new Color).Parse(cColor), :offset = nOffset ])
	oBrush.GradientStops.Add(oStop)
