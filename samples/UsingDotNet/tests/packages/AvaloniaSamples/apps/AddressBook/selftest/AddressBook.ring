# the checks of AddressBook.ring: run with  ring AddressBook.ring --selftest

func selfTest

	dnAssert("three contacts",oList.Items.Count,3)
	oList.SelectedIndex = 1
	avPump()
	dnAssert("the form shows the contact",oEmail.Text,"omar@example.com")
	dnAssert("the phone",oPhone.Text,"555-0102")
	# search
	oSearch.Text = "chen"
	avPump()
	dnAssert("a search",oList.Items.Count,1)
	dnAssert("the message",oMessage.Text,"1 of 3 contacts")
	oSearch.Text = "EXAMPLE"
	avPump()
	dnAssert("a search in the e-mail, in any case",oList.Items.Count,3)
	oSearch.Text = ""
	avPump()
	# add
	oName.Text = "Nora Ali"
	oEmail.Text = "nora"
	avClick(oButtons.Children.toList()[1])
	dnAssert("an e-mail without an at is refused",oMessage.Text,"The e-mail needs an @")
	oEmail.Text = "nora@example.com"
	avClick(oButtons.Children.toList()[1])
	dnAssert("a contact was added",oList.Items.Count,4)
	dnAssert("the message",oMessage.Text,"Added Nora Ali")
	# update
	oList.SelectedIndex = 3
	avPump()
	oPhone.Text = "555-9999"
	avClick(oButtons.Children.toList()[2])
	dnAssert("a contact was updated",aContacts[4][3],"555-9999")
	# delete
	oList.SelectedIndex = 0
	avPump()
	avClick(oButtons.Children.toList()[3])
	dnAssert("a contact was deleted",oList.Items.Count,3)
	dnAssert("the first one is gone",oList.Items.toList()[1],"Omar Hassan")
	dnAssert("the form is cleared",textOf(oName),"")
	oName.Text = ""
	oEmail.Text = "x@y"
	avClick(oButtons.Children.toList()[1])
	dnAssert("a name is needed",oMessage.Text,"A name is needed")
