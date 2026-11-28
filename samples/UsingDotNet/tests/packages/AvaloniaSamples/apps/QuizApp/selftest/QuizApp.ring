# the checks of QuizApp.ring: run with  ring QuizApp.ring --selftest

func selfTest

	dnAssert("the first question",oQuestion.Text,"How many bits are in a byte?")
	dnAssert("the answers",aAnswers[2].Content,"8")
	avClick(oNext)
	dnAssert("nothing was chosen",oFeedback.Text,"Choose an answer")
	aAnswers[2].IsChecked = True
	avClick(oNext)
	dnAssert("a right answer",oFeedback.Text,"Correct!")
	dnAssert("the score",nScore,1)
	dnAssert("the answers are locked",aAnswers[1].IsEnabled,False)
	avClick(oNext)
	dnAssert("the next question",oProgress.Text,"Question 2 of 5   Score: 1")
	aAnswers[1].IsChecked = True
	avClick(oNext)
	dnAssert("a wrong answer shows the right one",oFeedback.Text,"Wrong: the answer is Mercury")
	dnAssert("the score is the same",nScore,1)
	# the rest: the right answers
	avClick(oNext)
	for nNumber = 3 to 5
		aAnswers[aQuestions[nNumber][3]].IsChecked = True
		avClick(oNext)
		avClick(oNext)
	next
	dnAssert("the end",oQuestion.Text,"You scored 4 out of 5")
	dnAssert("the button offers a new game",oNext.Content,"Play again")
	avClick(oNext)
	dnAssert("a new game",oProgress.Text,"Question 1 of 5   Score: 0")
	dnAssert("the answers are back",aAnswers[1].IsVisible,True)
