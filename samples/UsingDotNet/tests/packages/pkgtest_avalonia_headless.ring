# Avalonia without a screen: the headless platform is started in this process (AppBuilder with UseHeadless), then geometry made from path text, controls,
# their properties, the layout of a panel (measure and arrange) and a window are used the way a program would use them
load "pkg.ring"
pkgUse("avaloniaheadless",[["Avalonia","11.2.3"],["Avalonia.Headless","11.2.3"]],[["Avalonia.Base.dll",["Avalonia","Avalonia.Media","Avalonia.Threading","Avalonia.Platform","Avalonia.Layout"]],["Avalonia.Controls.dll",["Avalonia.Controls","Avalonia.Controls.Primitives"]],["Avalonia.Headless.dll",["Avalonia.Headless"]]])
pkgImport("avaloniaheadless","Avalonia.Base.dll","Avalonia")
pkgImport("avaloniaheadless","Avalonia.Base.dll","Avalonia.Media")
pkgImport("avaloniaheadless","Avalonia.Controls.dll","Avalonia.Controls")
pkgImport("avaloniaheadless","Avalonia.Base.dll","Avalonia.Layout")
pkgImport("avaloniaheadless","Avalonia.Headless.dll","Avalonia.Headless")

# the platform: no screen, no drawing; the program thread is the UI thread
oBuilder = dnType("Avalonia.AppBuilder").callGeneric("Configure",["Avalonia.Application"],[])
oOptions = new AvaloniaHeadlessPlatformOptions()
oOptions.UseHeadlessDrawing = True
oBuilder = dnStatic("Avalonia.Headless.AvaloniaHeadlessPlatformExtensions","UseHeadless",[oBuilder,oOptions])
oBuilder.callMethod("SetupWithoutStarting",[])

# geometry needs the platform: a 10 x 20 rectangle at 5,5 made from path text
oGeometry = (new Geometry).Parse("M5,5 L15,5 L15,25 L5,25 Z")
dnAssert("the bounds of a geometry: x",oGeometry.Bounds.X,5)
dnAssert("the bounds of a geometry: width",oGeometry.Bounds.Width,10)
dnAssert("the bounds of a geometry: height",oGeometry.Bounds.Height,20)
dnAssert("a point inside",oGeometry.FillContains((new Point).@New([ :x = 10, :y = 10 ])),True)
dnAssert("a point outside",oGeometry.FillContains((new Point).@New([ :x = 50, :y = 50 ])),False)

# controls and their properties
oText = new TextBlock()
oText.Text = "Hello from Ring"
oText.FontSize = 20
dnAssert("the text of a text block",oText.Text,"Hello from Ring")
dnAssert("the font size",oText.FontSize,20)
oButton = new Button()
oButton.Content = "Press"
oButton.Width = 120
oButton.Height = 40
dnAssert("the content of a button",oButton.Content,"Press")
dnAssert("the width of a button",oButton.Width,120)
dnAssert("a button is enabled",oButton.IsEnabled,True)
oButton.IsEnabled = False
dnAssert("a button that is disabled",oButton.IsEnabled,False)
oBox = new TextBox()
oBox.Text = "typed"
dnAssert("the text of a text box",oBox.Text,"typed")

# the layout of a vertical panel: the desired size is the widest child and the sum of the heights
oPanel = new StackPanel()
oPanel.Spacing = 10
oFirst = new Border()
oFirst.Width = 100
oFirst.Height = 20
oSecond = new Border()
oSecond.Width = 60
oSecond.Height = 30
oPanel.Children.Add(oFirst)
oPanel.Children.Add(oSecond)
dnAssert("a panel has two children",oPanel.Children.Count,2)
oInfinite = (new Size).@New([ :width = 1000, :height = 1000 ])
oPanel.Measure(oInfinite)
dnAssert("the desired width",oPanel.DesiredSize.Width,100)
dnAssert("the desired height with the spacing",oPanel.DesiredSize.Height,60)
oPanel.Arrange((new Rect).Parse("0,0,300,200"))
dnAssert("the first child is at the top",oFirst.Bounds.Y,0)
dnAssert("the second child is below the first and the spacing",oSecond.Bounds.Y,30)
dnAssert("the size of the first child",oFirst.Bounds.Width,100)

# a grid with two columns: a position is stored as an attached property
oGrid = new Grid()
oGrid.ColumnDefinitions.Add(new ColumnDefinition())
oGrid.ColumnDefinitions.Add(new ColumnDefinition())
oGrid.Children.Add(oText)
oGrid.SetColumn(oText,1)
dnAssert("a grid has two columns",oGrid.ColumnDefinitions.Count,2)
dnAssert("the column of a child",oGrid.GetColumn(oText),1)

# a window with content: it is shown on the headless platform
oWindow = new Window()
oWindow.Title = "Ring window"
oWindow.Width = 400
oWindow.Height = 300
oWindow.Content = oPanel
dnAssert("the title of a window",oWindow.Title,"Ring window")
dnAssert("the content of a window",oWindow.Content.Children.Count,2)
oWindow.callMethod("Show",[])
dnAssert("the window has its size",oWindow.Width,400)
dnAssert("the window is visible",oWindow.IsVisible,True)
oWindow.callMethod("Close",[])
dnAssert("the window is closed",oWindow.IsVisible,False)

dnTestSummary()
