import Foundation

extension SGShader: SGShaderIntrinsicsProtocol {
	func length(_ v: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.length(v)
	}

	func abs(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.abs(x)
	}

	func cos(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.cos(x)
	}

	func sin(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.sin(x)
	}

	func acos(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.acos(x)
	}

	func asin(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.asin(x)
	}

	func pow(_ x: SGExpressionTokenProtocol, _ pow: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.pow(x, pow)
	}

	func min(_ arg1: SGExpressionTokenProtocol, _ arg2: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.min(arg1, arg2)
	}

	func max(_ arg1: SGExpressionTokenProtocol, _ arg2: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.max(arg1, arg2)
	}

	func clamp(_ x: SGExpressionTokenProtocol, _ l: SGExpressionTokenProtocol, _ h: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.clamp(x, l, h)
	}
}
