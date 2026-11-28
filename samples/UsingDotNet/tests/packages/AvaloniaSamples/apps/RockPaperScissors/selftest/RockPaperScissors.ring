# the checks of RockPaperScissors.ring: run with  ring RockPaperScissors.ring --selftest

func selfTest

	dnAssert("rock beats scissors",outcome(1,3),1)
	dnAssert("paper beats rock",outcome(2,1),1)
	dnAssert("scissors beat paper",outcome(3,2),1)
	dnAssert("rock loses to paper",outcome(1,2),-1)
	dnAssert("the same hand is a draw",outcome(2,2),0)
	chooseAgainst(1,3)
	dnAssert("a win",oResult.Text,"Rock against Scissors: You win")
	chooseAgainst(1,2)
	dnAssert("a loss",oResult.Text,"Rock against Paper: You lose")
	chooseAgainst(3,3)
	dnAssert("a draw",oResult.Text,"Scissors against Scissors: A draw")
	dnAssert("the score",oScore.Text,"Wins 1   Losses 1   Draws 1")
	avClick(oBar.Children.toList()[2])
	dnAssert("a click plays a game",nWins + nLosses + nDraws,4)
