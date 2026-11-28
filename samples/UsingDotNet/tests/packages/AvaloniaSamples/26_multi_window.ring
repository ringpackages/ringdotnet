# Several windows: the main window opens note windows; each one keeps its own text; closing the main window ends the program

load "avalonia.ring"
avUse()

oWindow = avWindow("Notes",340,180)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oCount = avText("0 note windows")
oPanel {
	Children.Add(avButton("New note","newNote()"))
	Children.Add(avButton("Close all notes","closeNotes()"))
	Children.Add(oCount)
}
aNotes = []          # the note windows

avRun(oWindow)

# --------------------------------------------------------------------------

func newNote

	oNote = avWindow("Note " + (len(aNotes) + 1),260,180)
	oNote.Content = new TextBox()
	oNote.Content.AcceptsReturn = True
	oNote.Content.Text = "Note " + (len(aNotes) + 1)
	oNote.Show([])
	aNotes + oNote
	showCount()

func closeNotes

	for oNote in aNotes
		oNote.Close([])
	next
	aNotes = []
	showCount()

func showCount

	oCount.Text = "" + len(aNotes) + " note windows"
