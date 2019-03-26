import Foundation

extension SGMetalShaderGen: SGShaderIntrinsicsProtocol {
	static let _length = SingleArgFunction("length")
	func length(_ v: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return SGGLSLShaderGen._length.call(v)
	}

	static let _abs = SingleArgFunction("abs")
	func abs(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return SGGLSLShaderGen._abs.call(x)
	}

	static let _cos = SingleArgFunction("cos")
	func cos(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return SGGLSLShaderGen._cos.call(x)
	}

	static let _sin = SingleArgFunction("sin")
	func sin(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return SGGLSLShaderGen._sin.call(x)
	}

	static let _acos = SingleArgFunction("acos")
	func acos(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return SGGLSLShaderGen._acos.call(x)
	}

	static let _asin = SingleArgFunction("asin")
	func asin(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return SGGLSLShaderGen._asin.call(x)
	}

	static let _pow = DoubleArgFunction("pow")
	func pow(_ x: SGExpressionTokenProtocol, _ pow: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return SGGLSLShaderGen._pow.call(x, pow)
	}

	static let _max = DoubleArgFunction("max")
	func max(_ arg1: SGExpressionTokenProtocol, _ arg2: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return SGGLSLShaderGen._max.call(arg1, arg2)
	}

	static let _min = DoubleArgFunction("min")
	func min(_ arg1: SGExpressionTokenProtocol, _ arg2: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return SGGLSLShaderGen._min.call(arg1, arg2)
	}

	static let _clamp = TripleArgFunction("clamp")
	func clamp(_ x: SGExpressionTokenProtocol, _ l: SGExpressionTokenProtocol, _ h: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return SGGLSLShaderGen._clamp.call(x, l, h)
	}
}
