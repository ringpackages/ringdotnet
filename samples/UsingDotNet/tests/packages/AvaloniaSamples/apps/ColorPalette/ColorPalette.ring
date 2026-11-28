# Color palette: a grid of colors made from hue, saturation and lightness; a click shows the code and the RGB values and adds the color to a history

load "../../avalonia.ring"
avUse()

nHues = 12
nShades = 6
aHistory = []
cCurrent = ""

oWindow = avWindow("Color palette",460,480)
oPanel = avStack(8,12)
oWindow.Content = oPanel
oGrid = new UniformGrid()
oGrid.Columns = nHues
oGrid.Rows = nShades
oGrid.Height = 220
aSwatches = []
for nShade = 1 to nShades
	for nHue = 1 to nHues
		cColor = colorAt(nHue,nShade)
		oSwatch = avButton("","pick('" + cColor + "')")
		oSwatch {
			HorizontalAlignment = "Stretch"
			VerticalAlignment = "Stretch"
			Margin = avThickness(1)
			Background = avBrush(cColor)
		}
		aSwatches + oSwatch
		oGrid.Children.Add(oSwatch)
	next
next
oPreview = new Border()
oPreview {
	Height = 50
	CornerRadius = (new CornerRadius).Parse("6")
	Background = avBrush("#DDDDDD")
}
oCode = avText("Click a color")
oCode.FontSize = 18
oHistory = new ListBox()
oHistory.Height = 90
oPanel {
	Children.Add(oGrid)
	Children.Add(oPreview)
	Children.Add(oCode)
	Children.Add(oHistory)
}

avRun(oWindow)

# --------------------------------------------------------------------------

# two hexadecimal digits
func hex2 nValue

	cDigits = "0123456789ABCDEF"
	nValue = floor(nValue + 0.5)
	return cDigits[floor(nValue / 16) + 1] + cDigits[nValue % 16 + 1]

# the code of a color from hue (0 to 360), saturation and lightness (0 to 1)
func hslToCode nHue, nSaturation, nLightness

	nC = (1 - fabs(2 * nLightness - 1)) * nSaturation
	nHuePart = nHue / 60
	nX = nC * (1 - fabs((nHuePart % 2) - 1))
	nM = nLightness - nC / 2
	nR = 0
	nG = 0
	nB = 0
	if nHuePart < 1
		nR = nC
		nG = nX
	but nHuePart < 2
		nR = nX
		nG = nC
	but nHuePart < 3
		nG = nC
		nB = nX
	but nHuePart < 4
		nG = nX
		nB = nC
	but nHuePart < 5
		nR = nX
		nB = nC
	else
		nR = nC
		nB = nX
	ok
	return "#" + hex2((nR + nM) * 255) + hex2((nG + nM) * 255) + hex2((nB + nM) * 255)

# the color of a swatch: the hue by column, the lightness by row
func colorAt nHue, nShade

	return hslToCode((nHue - 1) * 360 / nHues,0.8,0.9 - (nShade - 1) * 0.14)

func pick cColor

	cCurrent = cColor
	oPreview.Background = avBrush(cColor)
	oCode.Text = cColor + "   " + rgbText(cColor)
	if find(aHistory,cColor) = 0
		aHistory + cColor
		oHistory.Items.Add(cColor)
	ok

func rgbText cColor

	oColor = (new Color).Parse(cColor)
	return "rgb(" + oColor.R + ", " + oColor.G + ", " + oColor.B + ")"
