# the checks of KanbanBoard.ring: run with  ring KanbanBoard.ring --selftest

func selfTest

	dnAssert("the start text",oInfo.Text,"2 to do, 1 doing, 1 done")
	oNew.Text = "Call the client"
	avPump()
	addCard()
	dnAssert("a card was added to the first column",aLists[1].Items.Count,3)
	aLists[1].SelectedIndex = 0
	avPump()
	moveCard(1)
	dnAssert("the card moved to doing",aLists[2].Items.Count,2)
	dnAssert("it is the last card of doing",aLists[2].Items.toList()[2],"Write the report")
	dnAssert("the first column has two cards again",aLists[1].Items.Count,2)
	aLists[2].SelectedIndex = 1
	avPump()
	moveCard(1)
	dnAssert("the card moved to done",oInfo.Text,"2 to do, 1 doing, 2 done")
	aLists[3].SelectedIndex = 0
	avPump()
	moveCard(1)
	dnAssert("a card cannot go past the last column",aLists[3].Items.Count,2)
	aLists[3].SelectedIndex = 0
	avPump()
	moveCard(-1)
	dnAssert("a card moves back",aLists[2].Items.Count,2)
	aLists[1].SelectedIndex = 0
	avPump()
	deleteCard()
	dnAssert("a card was deleted",oInfo.Text,"1 to do, 2 doing, 1 done")
	dnAssert("the selection of one column clears the others",aLists[3].SelectedIndex,-1)
