import Foundation

extension SGGLSLShaderGen: SGShaderIntrinsicsProtocol {
	static let _cos = SingleArgFunction("cos")
	func cos(_ x: SGExpression) -> SGExpression {
		return SGGLSLShaderGen._cos.call(x)
	}

	static let _sin = SingleArgFunction("sin")
	func sin(_ x: SGExpression) -> SGExpression {
		return SGGLSLShaderGen._sin.call(x)
	}

	static let _acos = SingleArgFunction("acos")
	func acos(_ x: SGExpression) -> SGExpression {
		return SGGLSLShaderGen._acos.call(x)
	}

	static let _asin = SingleArgFunction("asin")
	func asin(_ x: SGExpression) -> SGExpression {
		return SGGLSLShaderGen._asin.call(x)
	}

	static let _pow = DoubleArgFunction("pow")
	func pow(_ x: SGExpression, _ pow: SGExpression) -> SGExpression {
		return SGGLSLShaderGen._pow.call(x, pow)
	}

	static let _max = DoubleArgFunction("max")
	func max(_ arg1: SGExpression, _ arg2: SGExpression) -> SGExpression {
		return SGGLSLShaderGen._max.call(arg1, arg2)
	}

	static let _min = DoubleArgFunction("min")
	func min(_ arg1: SGExpression, _ arg2: SGExpression) -> SGExpression {
		return SGGLSLShaderGen._min.call(arg1, arg2)
	}

	static let _clamp = TripleArgFunction("clamp")
	func clamp(_ x: SGExpression, _ l: SGExpression, _ h: SGExpression) -> SGExpression {
		return SGGLSLShaderGen._clamp.call(x, l, h)
	}
}
