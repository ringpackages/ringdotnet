# the checks of 26_multi_window.ring: run with  ring 26_multi_window.ring --selftest

func selfTest

	newNote()
	newNote()
	newNote()
	dnAssert("three note windows",oCount.Text,"3 note windows")
	dnAssert("the first note is open",aNotes[1].IsVisible,True)
	dnAssert("the title of the third note",aNotes[3].Title,"Note 3")
	dnAssert("the text of a note",aNotes[2].Content.Text,"Note 2")
	aNotes[2].Content.Text = "changed"
	dnAssert("a note keeps its own text",aNotes[1].Content.Text,"Note 1")
	oFirst = aNotes[1]
	closeNotes()
	dnAssert("the notes are closed",oFirst.IsVisible,False)
	dnAssert("no note windows",oCount.Text,"0 note windows")
