import Foundation

extension SGCVectorExpressionToken {
	var x: SGAriphmeticExpressionTokenProtocol {
		return SGCExpressionToken("\(self).x")
	}

	var y: SGAriphmeticExpressionTokenProtocol {
		return SGCExpressionToken("\(self).y")
	}

	var z: SGAriphmeticExpressionTokenProtocol {
		return SGCExpressionToken("\(self).z")
	}

	var w: SGAriphmeticExpressionTokenProtocol {
		return SGCExpressionToken("\(self).w")
	}

	var xy: SGVector2ExpressionTokenProtocol {
		return SGCVectorExpressionToken("\(self).xy")
	}

	var yx: SGVector2ExpressionTokenProtocol {
		return SGCVectorExpressionToken("\(self).yx")
	}
}
