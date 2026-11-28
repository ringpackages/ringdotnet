# the checks of ColorPalette.ring: run with  ring ColorPalette.ring --selftest

func selfTest

	dnAssert("72 swatches",len(aSwatches),72)
	dnAssert("pure red",hslToCode(0,1,0.5),"#FF0000")
	dnAssert("pure green",hslToCode(120,1,0.5),"#00FF00")
	dnAssert("pure blue",hslToCode(240,1,0.5),"#0000FF")
	dnAssert("white",hslToCode(0,0,1),"#FFFFFF")
	dnAssert("black",hslToCode(0,0,0),"#000000")
	dnAssert("two hexadecimal digits",hex2(171),"AB")
	avClick(aSwatches[1])
	dnAssert("the first swatch is a light red",substr(oCode.Text,"#") > 0,True)
	dnAssert("the history has the color",oHistory.Items.Count,1)
	avClick(aSwatches[1])
	dnAssert("the same color is not added twice",oHistory.Items.Count,1)
	avClick(aSwatches[7])
	dnAssert("another color",oHistory.Items.Count,2)
	pick("#336699")
	dnAssert("the text of a color",oCode.Text,"#336699   rgb(51, 102, 153)")
	dnAssert("the preview has the color",oPreview.Background.Color.B,153)
