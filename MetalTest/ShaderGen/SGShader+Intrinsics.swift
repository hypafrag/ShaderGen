import Foundation

extension SGShader: SGShaderIntrinsicsProtocol {
	func cos(_ x: SGExpression) -> SGExpression {
		return generator.cos(x)
	}

	func sin(_ x: SGExpression) -> SGExpression {
		return generator.sin(x)
	}

	func acos(_ x: SGExpression) -> SGExpression {
		return generator.acos(x)
	}

	func asin(_ x: SGExpression) -> SGExpression {
		return generator.asin(x)
	}

	func pow(_ x: SGExpression, _ pow: SGExpression) -> SGExpression {
		return generator.pow(x, pow)
	}

	func min(_ arg1: SGExpression, _ arg2: SGExpression) -> SGExpression {
		return generator.min(arg1, arg2)
	}

	func max(_ arg1: SGExpression, _ arg2: SGExpression) -> SGExpression {
		return generator.max(arg1, arg2)
	}

	func clamp(_ x: SGExpression, _ l: SGExpression, _ h: SGExpression) -> SGExpression {
		return generator.clamp(x, l, h)
	}
}
