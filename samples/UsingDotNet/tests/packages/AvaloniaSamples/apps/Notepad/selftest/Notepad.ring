# the checks of Notepad.ring: run with  ring Notepad.ring --selftest

func selfTest

	dnAssert("a new text",oStatus.Text,"(new)   0 characters, 0 lines")
	oEditor.Text = "one two" + nl + "three two"
	avPump()
	dnAssert("the status follows the text",oStatus.Text,"(new) *   17 characters, 2 lines")
	oFind.Text = "two"
	avPump()
	findNext()
	dnAssert("the first place",oStatus.Text,"Found at 5")
	dnAssert("the text is selected",oEditor.SelectedText,"two")
	findNext()
	dnAssert("the second place",oStatus.Text,"Found at 15")
	findNext()
	dnAssert("no more places",oStatus.Text,"Not found")
	findNext()
	dnAssert("the search starts again",oStatus.Text,"Found at 5")
	# save and open
	cName = "avalonia_notepad_check.txt"
	cFile = cName
	saveFile()
	dnAssert("the file was written",fexists(cName),True)
	dnAssert("the file has the text",read(cName),oEditor.Text)
	dnAssert("the changes are saved",lChanged,False)
	avClick(oNew)
	dnAssert("a new text is empty",textOf(),"")
	dnAssert("a new text has no file",cFile,"")
	remove(cName)
	# word wrap
	avClick(oWrap)
	dnAssert("word wrap on",oEditor.TextWrapping,"Wrap")
	avClick(oWrap)
	dnAssert("word wrap off",oEditor.TextWrapping,"NoWrap")
	dnAssert("two menus",oMenu.Items.Count,2)
