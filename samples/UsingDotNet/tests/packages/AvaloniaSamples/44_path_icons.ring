# Icons made from path text (PathIcon): buttons with an icon and a text; the icon color follows the button

load "avalonia.ring"
avUse()

oWindow = avWindow("Icons",460,220)
oPanel = avStack(12,16)
oWindow.Content = oPanel
oRow = avRow(10)
aIcons = []
oRow {
	Children.Add(iconButton("Home","M10,20 L10,40 L50,40 L50,20 L30,5 Z","#2E86AB"))
	Children.Add(iconButton("Star","M25,2 L31,18 L48,18 L35,28 L40,45 L25,35 L10,45 L15,28 L2,18 L19,18 Z","#F18F01"))
	Children.Add(iconButton("Plus","M20,5 L30,5 L30,20 L45,20 L45,30 L30,30 L30,45 L20,45 L20,30 L5,30 L5,20 L20,20 Z","#2A9D8F"))
}
oInfo = avText("Click an icon")
oPanel {
	Children.Add(oRow)
	Children.Add(oInfo)
}

avRun(oWindow)

# --------------------------------------------------------------------------

# a button with an icon and a text
func iconButton cName, cPath, cColor

	oIcon = new PathIcon()
	oIcon.Data = (new Geometry).Parse(cPath)
	oIcon.Foreground = avBrush(cColor)
	oIcon.Width = 24
	oIcon.Height = 24
	aIcons + oIcon
	oContent = avRow(6)
	oContent.Children.Add(oIcon)
	oContent.Children.Add(avText(cName))
	oButton = avButton("","clicked('" + cName + "')")
	oButton.Content = oContent
	return oButton

func clicked cName

	oInfo.Text = "You clicked " + cName
