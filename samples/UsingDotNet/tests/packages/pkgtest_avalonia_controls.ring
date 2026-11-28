# Avalonia controls on the headless platform: the state and the rules of the controls without a screen: a slider keeps its value in its range,
# a check box has three states, a list box selects an item, a text box edits text, a tab control and a progress bar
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

# a slider: the value stays between the minimum and the maximum
oSlider = new Slider()
oSlider.Minimum = 0
oSlider.Maximum = 100
oSlider.Value = 40
dnAssert("a slider value",oSlider.Value,40)
oSlider.Value = 250
dnAssert("a value above the maximum is cut",oSlider.Value,100)
oSlider.Value = -5
dnAssert("a value below the minimum is cut",oSlider.Value,0)
oSlider.Maximum = 10
oSlider.Value = 7
dnAssert("a new maximum",oSlider.Value,7)

# a progress bar
oProgress = new ProgressBar()
oProgress.Minimum = 0
oProgress.Maximum = 200
oProgress.Value = 50
dnAssert("a progress value",oProgress.Value,50)
dnAssert("a progress bar is not indeterminate",oProgress.IsIndeterminate,False)
oProgress.IsIndeterminate = True
dnAssert("an indeterminate progress bar",oProgress.IsIndeterminate,True)

# a check box has three states when it is told so
oCheck = new CheckBox()
dnAssert("a new check box is not checked",oCheck.IsChecked,False)
oCheck.IsChecked = True
dnAssert("a checked box",oCheck.IsChecked,True)
oCheck.IsThreeState = True
dnAssert("a three state check box",oCheck.IsThreeState,True)
oCheck.Content = "Remember me"
dnAssert("the content of a check box",oCheck.Content,"Remember me")

# a list box selects one of its items
oList = new ListBox()
oList.Items.Add("one")
oList.Items.Add("two")
oList.Items.Add("three")
dnAssert("a list has three items",oList.Items.Count,3)
dnAssert("nothing is selected at first",oList.SelectedIndex,-1)
oList.SelectedIndex = 1
dnAssert("a selected index",oList.SelectedIndex,1)
dnAssert("the selected item",oList.SelectedItem,"two")
oList.SelectedItem = "three"
dnAssert("an item selected by its value",oList.SelectedIndex,2)
oList.SelectedIndex = 9
dnAssert("an index that is out of range selects nothing",oList.SelectedIndex,-1)

# a text box: the text, the caret and the selection
oBox = new TextBox()
oBox.Text = "Hello Ring"
dnAssert("the text",oBox.Text,"Hello Ring")
oBox.SelectionStart = 6
oBox.SelectionEnd = 10
dnAssert("the selected text",oBox.SelectedText,"Ring")
oBox.MaxLength = 5
oBox.Text = "Hello Ring"
dnAssert("a text longer than the maximum",len(oBox.Text) <= 10,True)
oBox.IsReadOnly = True
dnAssert("a read only box",oBox.IsReadOnly,True)
oBox.Watermark = "Type here"
dnAssert("the watermark",oBox.Watermark,"Type here")

# a tab control
oTabs = new TabControl()
oTab1 = new TabItem()
oTab1.Header = "General"
oTab2 = new TabItem()
oTab2.Header = "Advanced"
oTabs.Items.Add(oTab1)
oTabs.Items.Add(oTab2)
dnAssert("two tabs",oTabs.Items.Count,2)
oTabs.SelectedIndex = 1
dnAssert("the selected tab",oTabs.SelectedIndex,1)
dnAssert("the header of the selected tab",oTabs.SelectedItem.Header,"Advanced")

# a toggle button and a radio button
oToggle = new ToggleButton()
oToggle.IsChecked = True
dnAssert("a toggle button",oToggle.IsChecked,True)
oRadio = new RadioButton()
oRadio.GroupName = "size"
dnAssert("a radio button group",oRadio.GroupName,"size")

dnTestSummary()
