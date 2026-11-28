# the checks of 45_canvas_zindex.ring: run with  ring 45_canvas_zindex.ring --selftest

func selfTest

	dnAssert("the Z index of the shapes",aShapes[1].ZIndex + aShapes[2].ZIndex + aShapes[3].ZIndex,6)
	front(1)
	dnAssert("a shape came to the front",aShapes[1].ZIndex,4)
	dnAssert("it is above the others",aShapes[1].ZIndex > aShapes[3].ZIndex,True)
	front(2)
	dnAssert("the next one is above that",aShapes[2].ZIndex,5)
	dnAssert("the number of shapes did not change",oCanvas.Children.Count,3)
	dnAssert("the shapes have their size",aShapes[1].Width,140)
