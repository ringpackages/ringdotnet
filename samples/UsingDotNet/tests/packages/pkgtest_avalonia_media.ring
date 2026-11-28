# Avalonia: colors (parse, channels, HSL and HSV), brushes, pens, gradients, transforms and fonts; no window and no platform is needed (geometry needs the platform: see the headless test)
load "pkg.ring"
pkgUse("avalonia",[["Avalonia","11.2.3"]],[["Avalonia.Base.dll",["Avalonia","Avalonia.Media"]]])
pkgImport("avalonia","Avalonia.Base.dll","Avalonia")
pkgImport("avalonia","Avalonia.Base.dll","Avalonia.Media")

# colors
oOrange = (new Color).Parse("#FF8000")
dnAssert("a parsed color: red",oOrange.R,255)
dnAssert("a parsed color: green",oOrange.G,128)
dnAssert("a parsed color: blue",oOrange.B,0)
dnAssert("a color without alpha is opaque",oOrange.A,255)
dnAssert("a color from its channels",(new Color).FromArgb(128,10,20,30).A,128)
dnAssert("a color from rgb",(new Color).FromRgb(1,2,3).B,3)
dnAssert("the text of a color",(new Color).FromRgb(255,0,0).ToString(),"Red")
dnAssert("an unnamed color has its code",(new Color).FromRgb(1,2,3).ToString(),"#ff010203")
dnAssert("a color as a number",(new Color).FromRgb(0,0,255).ToUInt32(),4278190335)
dnAssert("a named color",(new Color).Parse("Red").R,255)
dnAssert("the red of the Colors class",(new Colors).getRed().R,255)
dnAssert("the black of the Colors class",(new Colors).getBlack().ToString(),"Black")

# a color that is not valid
lError = 0
try
	(new Color).Parse("not a color")
catch
	lError = 1
done
dnAssert("a color that is not valid raises an error",lError,1)

# HSL and HSV
oRed = (new Color).FromRgb(255,0,0)
oHsl = oRed.callMethod("ToHsl",[])
dnAssert("red in HSL: hue",oHsl.H,0)
dnAssert("red in HSL: saturation",oHsl.S,1)
dnAssert("red in HSL: lightness",oHsl.L,0.5)
oHsv = oRed.callMethod("ToHsv",[])
dnAssert("red in HSV: value",oHsv.V,1)
oGreen = (new HslColor).FromHsl(120,1,0.5).callMethod("ToRgb",[])
dnAssert("green from HSL: green",oGreen.G,255)
dnAssert("green from HSL: red",oGreen.R,0)
oBlue = (new HsvColor).FromHsv(240,1,1).callMethod("ToRgb",[])
dnAssert("blue from HSV",oBlue.B,255)

# brushes
oBrush = new SolidColorBrush()
oBrush.Color = oOrange
dnAssert("a brush has a color",oBrush.Color.G,128)
dnAssert("a brush is changed",oBrush.Opacity,1)
oBrush.Opacity = 0.25
dnAssert("the opacity of a brush",oBrush.Opacity,0.25)
oPen = new Pen()
oPen.Thickness = 3
oPen.Brush = oBrush
dnAssert("the thickness of a pen",oPen.Thickness,3)
dnAssert("the brush of a pen",oPen.Brush.Color.R,255)

# a gradient of two stops
oGradient = new LinearGradientBrush()
oStop1 = (new GradientStop).@New([ :color = oRed, :offset = 0 ])
oStop2 = (new GradientStop).@New([ :color = oBlue, :offset = 1 ])
oGradient.GradientStops.Add(oStop1)
oGradient.GradientStops.Add(oStop2)
dnAssert("a gradient has two stops",oGradient.GradientStops.Count,2)
dnAssert("the offset of the last stop",oGradient.GradientStops.toList()[2].Offset,1)

# transforms: a rotation of 90 degrees turns the point 1,0 to 0,1
oRotation = (new RotateTransform).@New(90)
dnAssert("the angle of a rotation",oRotation.Angle,90)
oMatrix = oRotation.Value
oPoint = (new Point).@New([ :x = 1, :y = 0 ])
oTurned = oPoint.Transform(oMatrix)
dnAssert("a turned point: x",floor(oTurned.X * 1000 + 0.5) / 1000,0)
dnAssert("a turned point: y",floor(oTurned.Y * 1000 + 0.5) / 1000,1)
oScale = (new ScaleTransform).@New([ :scaleX = 2, :scaleY = 4 ])
dnAssert("the scale of a transform",oScale.ScaleY,4)

# fonts
oFont = (new FontFamily).@New("Arial")
dnAssert("a font family name",oFont.Name,"Arial")

dnTestSummary()
