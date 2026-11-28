/*
	Avalonia helpers for the samples of this folder (Avalonia is a cross platform GUI library: windows, controls, layout, drawing, themes)

	load "../avalonia.ring"          (an application in apps/<Name>/ loads "../../avalonia.ring")
	avUse()
	oWindow = avWindow("Hello",300,200)
	oWindow.Content = avText("Hello from Avalonia")
	avRun(oWindow)

	avUse() restores the packages (the first run needs nuget.org), makes the Ring classes of Avalonia, starts the platform of the system (Windows,
	Linux or macOS) with the Fluent theme, and imports the namespaces. Classes that Avalonia has with the name of a class of the library keep a
	prefix (AvaloniaVector). A program runs itself as a test with: ring app.ring --selftest (see avTest and avEnd).
*/

# the folder of this file: the folder of the packages is its parent
cAvFile = filename()
cAvFolder = left(cAvFile,len(cAvFile) - len("avalonia.ring"))
eval('load "' + cAvFolder + '../pkg.ring"')

oAvApp = ""          # the application of the program
oAvWindow = ""       # the window that avRun shows
oAvCts = ""          # a CancellationTokenSource: the loop of the application runs until it is cancelled
oAvWatchdog = ""     # a timer that ends a program that runs itself as a test when its checks never finish
nAvChecks = 0

# ---------------------------------------------------------------- starting

# Restore and load Avalonia, start the platform with the Fluent theme and import the namespaces of the classes that the samples use
func avUse

	aNamespaces = ["Avalonia","Avalonia.Media","Avalonia.Media.Imaging","Avalonia.Threading","Avalonia.Layout","Avalonia.Input","Avalonia.Interactivity",
		"Avalonia.Controls","Avalonia.Controls.Primitives","Avalonia.Controls.Shapes","Avalonia.Controls.Documents","Avalonia.Controls.Templates","Avalonia.Controls.Notifications","Avalonia.Styling","Avalonia.Platform","Avalonia.Data","Avalonia.Collections"]
	pkgUse("avaloniadesktop",[["Avalonia","11.2.3"],["Avalonia.Desktop","11.2.3"],["Avalonia.Themes.Fluent","11.2.3"]],
		[["Avalonia.Base.dll;Avalonia.Controls.dll",aNamespaces],["Avalonia.Themes.Fluent.dll",["Avalonia.Themes.Fluent"]],["Avalonia.Desktop.dll",[]],
		["Avalonia.Win32.dll",[]],["Avalonia.X11.dll",[]],["Avalonia.Native.dll",[]],["Avalonia.FreeDesktop.dll",[]],["Avalonia.Skia.dll",[]],
		["SkiaSharp.dll",[]],["HarfBuzzSharp.dll",[]]])
	for cNamespace in aNamespaces
		pkgImport("avaloniadesktop","",cNamespace)
	next
	pkgImport("avaloniadesktop","","Avalonia.Themes.Fluent")
	dnImport("System")
	dnImport("System.Threading")
	oBuilder = dnType("Avalonia.AppBuilder").callGeneric("Configure",["Avalonia.Application"],[])
	oBuilder = dnStatic("Avalonia.AppBuilderDesktopExtensions, Avalonia.Desktop","UsePlatformDetect",[oBuilder])
	oBuilder.callMethod("SetupWithoutStarting",[])
	oAvApp = (new Application).getCurrent()
	oAvApp.Styles.Add(new FluentTheme())

# ---------------------------------------------------------------- quick controls

# A window of nWidth x nHeight, centered on the screen
func avWindow  cTitle, nWidth, nHeight

	av_oWindow = new Window()
	av_oWindow.Title = cTitle
	av_oWindow.Width = nWidth
	av_oWindow.Height = nHeight
	av_oWindow.WindowStartupLocation = "CenterScreen"
	return av_oWindow

# A TextBlock (a plain text) with a text
func avText  cText

	av_oText = new TextBlock()
	av_oText.Text = cText
	return av_oText

# A button; cClickCode is Ring code run when it is clicked
func avButton  cText, cClickCode

	av_oButton = new Button()
	av_oButton.Content = cText
	if cClickCode != ""
		av_oButton.setClickEvent(cClickCode)
	ok
	return av_oButton

# A brush from a name or a code: avBrush("Red"), avBrush("#336699")
func avBrush  cColor

	av_oBrush = new SolidColorBrush()
	av_oBrush.Color = (new Color).Parse(cColor)
	return av_oBrush

# A thickness (margin, padding) of the same size on every side
func avThickness  nSize

	return (new Thickness).@New([ :uniformLength = nSize ])

# A thickness with a size for each side: avMargin(left,top,right,bottom)
func avMargin  nLeft, nTop, nRight, nBottom

	return (new Thickness).@New([ :left = nLeft, :top = nTop, :right = nRight, :bottom = nBottom ])

# A vertical stack panel with a space between the children and a margin around them
func avStack  nSpacing, nMargin

	av_oStack = new StackPanel()
	av_oStack.Spacing = nSpacing
	av_oStack.Margin = avThickness(nMargin)
	return av_oStack

# A horizontal stack panel with a space between the children
func avRow  nSpacing

	av_oRow = new StackPanel()
	av_oRow.Orientation = "Horizontal"
	av_oRow.Spacing = nSpacing
	return av_oRow

# Click a button (or a menu item) the way a user does: its Click event is raised (the checks of the programs use it)
func avClick  oControl

	oControl.RaiseEvent((new RoutedEventArgs).@New([ :routedEvent = oControl.ClickEvent ]))

# ---------------------------------------------------------------- running and testing

# True when the program was started with --selftest: it drives itself and exits
func avSelfTest

	return find(sysargv,"--selftest") > 0

# A window that runs as a test is invisible and not in the taskbar (set the environment variable RINGDOTNET_SHOW to see it)
func avQuiet  oWindow

	if avSelfTest() and sysget("RINGDOTNET_SHOW") = ""
		oWindow.ShowInTaskbar = False
		oWindow.Opacity = 0
	ok

# Show the window and run the loop of the application until the window is closed. With --selftest the checks in selftest/<program>.ring next to
# the program run once the window is open (see dnLoadSelfTest: they are in the function selfTest), the window closes and the result is printed.
func avRun  oWindow

	avQuiet(oWindow)
	oAvWindow = oWindow
	oAvCts = new CancellationTokenSource()
	oWindow.setClosedEvent("avStop()")
	lChecks = False
	if avSelfTest()
		lChecks = dnLoadSelfTest()
		if lChecks
			oWindow.setOpenedEvent("avChecks()")
			# a program that never finishes its checks is closed after a while
			oAvWatchdog = new DispatcherTimer()
			oAvWatchdog.Interval = dnStatic("System.TimeSpan","FromSeconds",[60])
			oAvWatchdog.setTickEvent("avTimeout()")
			oAvWatchdog.Start()
		ok
	ok
	oWindow.Show([])
	oAvApp.Run(oAvCts.Token)
	if lChecks
		avEnd()
	ok

# The loop of the application ends when its window is closed
func avStop

	oAvCts.Cancel([])

func avChecks

	selfTest()
	oAvWindow.Close([])

func avTimeout

	nDotNetFail++
	? "FAIL: the checks did not finish in 60 seconds"
	oAvWindow.Close([])

# Print the result of a test run ("SELFTEST OK" or "SELFTEST FAILED")
func avEnd

	if not avSelfTest()
		return
	but nDotNetFail = 0
		? "SELFTEST OK (" + nDotNetPass + " checks)"
	else
		? "SELFTEST FAILED"
	ok

# Run Ring code on the next turn of the loop of the application (the code of a control that must wait until the layout is done)
func avLater  cCode

	av_oLater = new DispatcherTimer()
	av_oLater.Interval = dnStatic("System.TimeSpan","FromMilliseconds",[1])
	av_oLater.setTickEvent("av_oLater.Stop()" + nl + cCode)
	av_oLater.Start()

# Run what is waiting in the queue of the loop of the application (some events, as the TextChanged event of a text box, are raised from the queue,
# so a check that changes a text and then looks at what the event did calls avPump() first)
func avPump

	dnStatic("Avalonia.Threading.Dispatcher","get_UIThread",[]).RunJobs([])
