# the checks of BMICalculator.ring: run with  ring BMICalculator.ring --selftest

func selfTest

	dnAssert("the start class",oClass.Text,"Normal weight")
	dnAssert("the start index",oIndex.Text,"BMI 22.90")
	oWeight.Value = 50
	dnAssert("underweight",oClass.Text,"Underweight")
	oWeight.Value = 85
	dnAssert("overweight",oClass.Text,"Overweight")
	oWeight.Value = 110
	dnAssert("obese",oClass.Text,"Obese")
	dnAssert("the bar follows the index",oBar.Value > 30,True)
	dnAssert("a known index",bmi(81,180),25)
	dnAssert("the limits of the classes",classOf(18.5) + "," + classOf(25) + "," + classOf(30),"Normal weight,Overweight,Obese")
