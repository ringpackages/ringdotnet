# An address book: a list of contacts with a search box and a form; add, change and delete contacts

load "../../avalonia.ring"
avUse()

aContacts = [["Ann Smith","ann@example.com","555-0101"],["Omar Hassan","omar@example.com","555-0102"],["Lee Chen","lee@example.com","555-0103"]]
aShown = []          # the numbers of the contacts that the list shows

oWindow = avWindow("Address book",560,420)
oDock = new DockPanel()
oDock.Margin = avThickness(12)
oWindow.Content = oDock
oSearch = new TextBox()
oSearch.Watermark = "Search"
oSearch.setTextChangedEvent("showList()")
oDock.SetDock(oSearch,"Top")
oList = new ListBox()
oList.Width = 200
oList.setSelectionChangedEvent("selected()")
oDock.SetDock(oList,"Left")
oForm = avStack(6,10)
oName = new TextBox()
oName.Watermark = "Name"
oEmail = new TextBox()
oEmail.Watermark = "E-mail"
oPhone = new TextBox()
oPhone.Watermark = "Phone"
oMessage = avText("")
oButtons = avRow(6)
oButtons {
	Children.Add(avButton("Add","addContact()"))
	Children.Add(avButton("Update","updateContact()"))
	Children.Add(avButton("Delete","deleteContact()"))
}
oForm {
	Children.Add(oName)
	Children.Add(oEmail)
	Children.Add(oPhone)
	Children.Add(oButtons)
	Children.Add(oMessage)
}
oDock {
	Children.Add(oSearch)
	Children.Add(oList)
	Children.Add(oForm)
}
showList()

avRun(oWindow)

# --------------------------------------------------------------------------

func textOf oBox

	cText = oBox.Text
	if isstring(cText)
		return cText
	ok
	return ""

# the contacts that match the search text (in the name or the e-mail)
func showList

	if not isobject(oMessage)
		return
	ok
	cSearch = lower(textOf(oSearch))
	oList.Items.Clear()
	aShown = []
	for nContact = 1 to len(aContacts)
		if cSearch = "" or substr(lower(aContacts[nContact][1]),cSearch) > 0 or substr(lower(aContacts[nContact][2]),cSearch) > 0
			aShown + nContact
			oList.Items.Add(aContacts[nContact][1])
		ok
	next
	oMessage.Text = "" + len(aShown) + " of " + len(aContacts) + " contacts"

# the number of the contact that is selected (0 when none)
func current

	nLine = oList.SelectedIndex
	if nLine < 0 or nLine >= len(aShown)
		return 0
	ok
	return aShown[nLine + 1]

func selected

	nContact = current()
	if nContact > 0
		oName.Text = aContacts[nContact][1]
		oEmail.Text = aContacts[nContact][2]
		oPhone.Text = aContacts[nContact][3]
	ok

# a name and an e-mail with an @ are needed
func valid

	if textOf(oName) = ""
		oMessage.Text = "A name is needed"
		return False
	ok
	if substr(textOf(oEmail),"@") = 0
		oMessage.Text = "The e-mail needs an @"
		return False
	ok
	return True

func addContact

	if valid()
		aContacts + [textOf(oName),textOf(oEmail),textOf(oPhone)]
		showList()
		oMessage.Text = "Added " + textOf(oName)
	ok

func updateContact

	nContact = current()
	if nContact > 0 and valid()
		aContacts[nContact] = [textOf(oName),textOf(oEmail),textOf(oPhone)]
		showList()
		oMessage.Text = "Updated " + textOf(oName)
	ok

func deleteContact

	nContact = current()
	if nContact > 0
		del(aContacts,nContact)
		showList()
		oName.Text = ""
		oEmail.Text = ""
		oPhone.Text = ""
	ok
