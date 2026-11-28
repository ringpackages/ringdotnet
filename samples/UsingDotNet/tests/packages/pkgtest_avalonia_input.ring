# Avalonia input on the headless platform: the text that the window receives goes to the control that has the focus (typing, replacing a selection, limits, read only boxes)
load "pkg.ring"
pkgUse("avaloniaheadless",[["Avalonia","11.2.3"],["Avalonia.Headless","11.2.3"]],[["Avalonia.Base.dll",["Avalonia","Avalonia.Media","Avalonia.Threading","Avalonia.Platform","Avalonia.Layout"]],["Avalonia.Controls.dll",["Avalonia.Controls","Avalonia.Controls.Primitives"]],["Avalonia.Headless.dll",["Avalonia.Headless"]]])
pkgImport("avaloniaheadless","Avalonia.Base.dll","Avalonia")
pkgImport("avaloniaheadless","Avalonia.Base.dll","Avalonia.Media")
pkgImport("avaloniaheadless","Avalonia.Controls.dll","Avalonia.Controls")
pkgImport("avaloniaheadless","Avalonia.Controls.dll","Avalonia.Controls.Primitives")
pkgImport("avaloniaheadless","Avalonia.Headless.dll","Avalonia.Headless")

oBuilder = dnType("Avalonia.AppBuilder").callGeneric("Configure",["Avalonia.Application"],[])
oOptions = new AvaloniaHeadlessPlatformOptions()
oOptions.UseHeadlessDrawing = True
oBuilder = dnStatic("Avalonia.Headless.AvaloniaHeadlessPlatformExtensions","UseHeadless",[oBuilder,oOptions])
oBuilder.callMethod("SetupWithoutStarting",[])

# the window and two text boxes: the window sends the typed text to the box that has the focus
oWindow = new Window()
oWindow.Width = 300
oWindow.Height = 200
oPanel = new StackPanel()
oFirst = new TextBox()
oSecond = new TextBox()
oPanel.Children.Add(oFirst)
oPanel.Children.Add(oSecond)
oWindow.Content = oPanel
oWindow.callMethod("Show",[])
cWindow = "Avalonia.Headless.HeadlessWindowExtensions"

oFirst.callMethod("Focus",[])
dnAssert("the first box has the focus",oFirst.IsFocused,True)
dnAssert("the second box has not",oSecond.IsFocused,False)
dnStatic(cWindow,"KeyTextInput",[oWindow,"Hello"])
dnStatic(cWindow,"KeyTextInput",[oWindow," Ring"])
dnAssert("typed text is added to the box with the focus",oFirst.Text,"Hello Ring")
dnAssert("the other box is empty",oSecond.Text.isNull(),True)
dnAssert("the caret is after the text",oFirst.CaretIndex,10)

# the focus moves: the text goes to the other box
oSecond.callMethod("Focus",[])
dnAssert("the second box has the focus now",oSecond.IsFocused,True)
dnStatic(cWindow,"KeyTextInput",[oWindow,"second"])
dnAssert("the text went to the second box",oSecond.Text,"second")
dnAssert("the first box is not changed",oFirst.Text,"Hello Ring")

# typing replaces the selected text
oFirst.callMethod("Focus",[])
oFirst.SelectionStart = 6
oFirst.SelectionEnd = 10
dnAssert("the selection",oFirst.SelectedText,"Ring")
dnStatic(cWindow,"KeyTextInput",[oWindow,"World"])
dnAssert("the selection was replaced",oFirst.Text,"Hello World")

# a box with a limit takes only what fits
oLimited = new TextBox()
oLimited.MaxLength = 4
oPanel.Children.Add(oLimited)
oLimited.callMethod("Focus",[])
dnStatic(cWindow,"KeyTextInput",[oWindow,"abcdefgh"])
dnAssert("a text longer than the limit is cut",oLimited.Text,"abcd")

# a read only box does not change
oLocked = new TextBox()
oLocked.Text = "fixed"
oLocked.IsReadOnly = True
oPanel.Children.Add(oLocked)
oLocked.callMethod("Focus",[])
dnStatic(cWindow,"KeyTextInput",[oWindow,"more"])
dnAssert("a read only box keeps its text",oLocked.Text,"fixed")

oWindow.callMethod("Close",[])
dnTestSummary()
