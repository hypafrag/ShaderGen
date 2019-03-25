import Foundation

extension SGCVectorExpressionToken {
	var x: SGExpressionTokenProtocol {
		return SGCExpressionToken("\(self).x")
	}

	var y: SGExpressionTokenProtocol {
		return SGCExpressionToken("\(self).y")
	}

	var z: SGExpressionTokenProtocol {
		return SGCExpressionToken("\(self).z")
	}

	var w: SGExpressionTokenProtocol {
		return SGCExpressionToken("\(self).w")
	}

	var xy: SGVector2ExpressionTokenProtocol {
		return SGCVectorExpressionToken("\(self).xy")
	}

	var yx: SGVector2ExpressionTokenProtocol {
		return SGCVectorExpressionToken("\(self).yx")
	}
}
