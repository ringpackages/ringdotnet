# The parts of the RingDotNet documentation that only RingDotNet needs (docproject.ring loads this file):
#
# * {{stats}}: the numbers of the home page
# * @APPS@ and @CLASSES@ in the pages
# * the class reference made from the .NET API (apipages.ring): docs/api/<namespace>.html, docs/assets/api-index.js and the page docs/src/api.html

# the class reference is made before the pages: its index page is the HTML page docs/src/api.html
func dotnetPrebuild

	if fexists(hereFolder() + "/tools/api-data/api.jsonl")
		aApi = buildApiPages(docsFolder())
		? "class reference: " + aApi[1] + " classes in " + aApi[2] + " namespaces"
	ok

func dotnetPlaceholders

	return [["@APPS@","" + countApplications()],["@CLASSES@",statsValues()[:classes]]]

# {{stats}}
func statsHtml cText

	aStats = statsValues()
	aCells = [["Namespaces",aStats[:namespaces]],["Wrapped classes",aStats[:classes]],["Forms samples",aStats[:forms]],["WPF samples",aStats[:wpf]],["Avalonia programs",aStats[:avalonia]],["Applications",aStats[:apps]],["Test files",aStats[:tests]]]
	cCells = ""
	for aCell in aCells
		cCells += '<div class="stat"><b>' + aCell[2] + "</b><span>" + aCell[1] + "</span></div>"
	next
	return '<div class="stats">' + cCells + "</div>"

# the applications that have a window (the same rule as the gallery of the applications)
func countApplications

	nCount = 0
	cFolder = rootFolder() + "/samples/UsingDotNet/applications"
	aDirs = listNames(cFolder)
	for cDir in aDirs
		cMain = cFolder + "/" + cDir + "/" + cDir + ".ring"
		if not fexists(cMain) or cDir = "WebApi"
			loop
		ok
		cSrc = readText(cMain)
		if substr(cSrc,'"System.Windows') = 0 and substr(cSrc,"dnUseDesktop") = 0
			loop
		ok
		nCount++
	next
	return nCount

# the Avalonia programs: the numbered programs and the applications
func countAvalonia

	nCount = countFiles("samples/UsingDotNet/tests/packages/AvaloniaSamples")
	if fexists(rootFolder() + "/samples/UsingDotNet/tests/packages/AvaloniaSamples/avalonia.ring")
		nCount--
	ok
	cFolder = rootFolder() + "/samples/UsingDotNet/tests/packages/AvaloniaSamples/apps"
	aDirs = listNames(cFolder)
	for cDir in aDirs
		if fexists(cFolder + "/" + cDir + "/" + cDir + ".ring")
			nCount++
		ok
	next
	return nCount

# the numbers of the home page: [:namespaces, :classes, :forms, :wpf, :avalonia, :apps, :tests]
func statsValues

	cGen = rootFolder() + "/libraries/dotnetlib/generated"
	nClasses = 0
	nWith = 0
	aFiles = listNames(cGen)
	for cFile in aFiles
		if hasSuffix(cFile,".classes.ring")
			cText = readText(cGen + "/" + cFile)
			nHere = (len(cText) - len(substr(cText,nl + "Class ",""))) / 7
			if hasPrefix(cText,"Class ")
				nHere++
			ok
			nClasses += nHere
			if nHere > 0
				nWith++
			ok
		ok
	next
	nApps = 0
	cApps = rootFolder() + "/samples/UsingDotNet/applications"
	aDirs = listNames(cApps)
	for cDir in aDirs
		if fexists(cApps + "/" + cDir + "/" + cDir + ".ring")
			nApps++
		ok
	next
	nTests = 0
	aTestFiles = listNames(rootFolder() + "/samples/UsingDotNet/tests")
	for cFile in aTestFiles
		if hasPrefix(cFile,"test_")
			nTests++
		ok
	next
	return [:namespaces = "" + nWith,:classes = thousands(nClasses),:forms = "" + countFiles("samples/UsingDotNet/Forms"),:wpf = "" + countFiles("samples/UsingDotNet/Wpf"),:avalonia = "" + countAvalonia(),:apps = "" + nApps,:tests = "" + nTests]

func countFiles cRel

	cFolder = rootFolder() + "/" + cRel
	if not direxists(cFolder)
		return 0
	ok
	nCount = 0
	aFiles = listNames(cFolder)
	for cFile in aFiles
		if hasSuffix(cFile,".ring")
			nCount++
		ok
	next
	return nCount

# ringdoc shoot: the screenshots of the tutorial programs (:shotlist). Some need the program in a later state: the code of tutorialshots.ring runs
# just before the window is shown (in a temporary copy)
func tutorialShots

	aShots = []
	for aShot in aTutorialShots
		cMarker = substr(substr(aShot[3],"{tab}",char(9)),"{nl}",nl)
		cCode = substr(substr(aShot[4],"{tab}",char(9)),"{nl}",nl)
		cDelete = ""
		# the address book keeps its contacts in a file: every shot starts with a new one
		if aShot[1] = "ch12_addressbook.ring"
			cDelete = "addressbook.db"
		ok
		aShots + ["tutorials","samples/UsingDotNet/tutorials",aShot[1],"tut-" + aShot[2] + ".png",aShot[5],cMarker,cCode,cDelete]
	next
	return aShots
