# Rich text: one TextBlock with runs of different formats (Inlines: Run, Bold, Italic, Underline, LineBreak)

load "avalonia.ring"
avUse()

oWindow = avWindow("Rich text",460,260)
oText = new TextBlock()
oText {
	Margin = avThickness(16)
	TextWrapping = "Wrap"
	FontSize = 16
}
oWindow.Content = oText
add(oText,"Plain text, ","")
add(oText,"bold text","Bold")
add(oText,", ","")
add(oText,"italic text","Italic")
add(oText,", ","")
add(oText,"underlined text","Underline")
oText.Inlines.Add(new DocumentsLineBreak())
add(oText,"A red word","Red")
add(oText," and a big one","Big")

avRun(oWindow)

# --------------------------------------------------------------------------

# a run of text with a format
func add oBlock, cText, cFormat

	oRun = new Run()
	oRun.Text = cText
	switch cFormat
	on "Bold"
		oRun.FontWeight = "Bold"
	on "Italic"
		oRun.FontStyle = "Italic"
	on "Underline"
		oRun.TextDecorations = (new TextDecorations).getUnderline()
	on "Red"
		oRun.Foreground = avBrush("Red")
	on "Big"
		oRun.FontSize = 30
	off
	oBlock.Inlines.Add(oRun)
