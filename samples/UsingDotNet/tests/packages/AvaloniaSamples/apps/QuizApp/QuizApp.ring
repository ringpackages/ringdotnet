# A quiz: a question with four answers (radio buttons), the score, and a result at the end

load "../../avalonia.ring"
avUse()

# [question, [answers], index of the right answer]
aQuestions = [
	["How many bits are in a byte?",["4","8","16","32"],2],
	["Which planet is closest to the Sun?",["Venus","Earth","Mercury","Mars"],3],
	["What is the capital of Egypt?",["Cairo","Alexandria","Giza","Luxor"],1],
	["What is 7 times 8?",["54","56","58","64"],2],
	["Which language is this program written in?",["Python","Ring","Lua","Java"],2]
]
nQuestion = 1
nScore = 0
lAnswered = False

oWindow = avWindow("Quiz",460,360)
oPanel = avStack(8,16)
oWindow.Content = oPanel
oProgress = avText("")
oQuestion = avText("")
oQuestion.FontSize = 18
oQuestion.TextWrapping = "Wrap"
aAnswers = []
for nAnswer = 1 to 4
	oRadio = new RadioButton()
	oRadio.GroupName = "answers"
	aAnswers + oRadio
next
oFeedback = avText("")
oNext = avButton("Check","check()")
oPanel {
	Children.Add(oProgress)
	Children.Add(oQuestion)
}
for oRadio in aAnswers
	oPanel.Children.Add(oRadio)
next
oPanel {
	Children.Add(oFeedback)
	Children.Add(oNext)
}
showQuestion()

avRun(oWindow)

# --------------------------------------------------------------------------

func showQuestion

	aQuestion = aQuestions[nQuestion]
	oProgress.Text = "Question " + nQuestion + " of " + len(aQuestions) + "   Score: " + nScore
	oQuestion.Text = aQuestion[1]
	for nAnswer = 1 to 4
		aAnswers[nAnswer].Content = aQuestion[2][nAnswer]
		aAnswers[nAnswer].IsChecked = False
		aAnswers[nAnswer].IsEnabled = True
	next
	oFeedback.Text = ""
	oNext.Content = "Check"
	lAnswered = False

# the number of the answer that is checked (0 when none is)
func chosen

	for nAnswer = 1 to 4
		if aAnswers[nAnswer].IsChecked
			return nAnswer
		ok
	next
	return 0

func check

	if nQuestion > len(aQuestions)
		restart()
		return
	ok
	if lAnswered
		nQuestion++
		if nQuestion > len(aQuestions)
			finish()
		else
			showQuestion()
		ok
		return
	ok
	nChosen = chosen()
	if nChosen = 0
		oFeedback.Text = "Choose an answer"
		return
	ok
	lAnswered = True
	if nChosen = aQuestions[nQuestion][3]
		nScore++
		oFeedback.Text = "Correct!"
	else
		oFeedback.Text = "Wrong: the answer is " + aQuestions[nQuestion][2][aQuestions[nQuestion][3]]
	ok
	for oRadio in aAnswers
		oRadio.IsEnabled = False
	next
	oProgress.Text = "Question " + nQuestion + " of " + len(aQuestions) + "   Score: " + nScore
	oNext.Content = "Next"

func finish

	oProgress.Text = "Finished"
	oQuestion.Text = "You scored " + nScore + " out of " + len(aQuestions)
	for oRadio in aAnswers
		oRadio.IsVisible = False
	next
	oFeedback.Text = ""
	oNext.Content = "Play again"

func restart

	nQuestion = 1
	nScore = 0
	for oRadio in aAnswers
		oRadio.IsVisible = True
	next
	showQuestion()
