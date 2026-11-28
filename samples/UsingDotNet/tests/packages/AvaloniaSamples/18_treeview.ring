# A tree view: folders and files; selecting an item shows its path

load "avalonia.ring"
avUse()

oWindow = avWindow("Tree",420,340)
oDock = new DockPanel()
oWindow.Content = oDock
oPath = avText("Select an item")
oPath.Margin = avThickness(6)
oDock.SetDock(oPath,"Bottom")
oTree = new TreeView()
oTree.setSelectionChangedEvent("selected()")

oProject = node("project",["src","docs","README.md"])
oSource = oProject.Items.toList()[1]
for cFile in ["main.ring","helpers.ring","tests.ring"]
	oSource.Items.Add(node(cFile,[]))
next
oDocs = oProject.Items.toList()[2]
oDocs.Items.Add(node("guide.md",[]))
oDocs.Items.Add(node("api.md",[]))
oTree.Items.Add(oProject)
oProject.IsExpanded = True
oDock {
	Children.Add(oPath)
	Children.Add(oTree)
}
aParents = []

avRun(oWindow)

# --------------------------------------------------------------------------

# an item with a header and children (the names of items)
func node cHeader, aChildren

	oItem = new TreeViewItem()
	oItem.Header = cHeader
	for cChild in aChildren
		oItem.Items.Add(node(cChild,[]))
	next
	return oItem

func selected

	oItem = oTree.SelectedItem
	if isobject(oItem) and not oItem.isNull()
		oPath.Text = "Selected: " + oItem.Header
	ok

# the number of items of a tree (an item and everything below it)
func countItems oItem

	nCount = 1
	for oChild in oItem.Items.toList()
		nCount += countItems(oChild)
	next
	return nCount
