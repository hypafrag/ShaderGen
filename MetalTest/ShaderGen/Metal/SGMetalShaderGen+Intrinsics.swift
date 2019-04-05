import Foundation

extension SGMetalShaderGen: SGShaderIntrinsicsProtocol {
	static let _length = SingleArgFunction("length")
	func length(_ v: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._length.call(v)
	}

	static let _abs = SingleArgFunction("abs")
	func abs(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._abs.call(x)
	}

	static let _cos = SingleArgFunction("cos")
	func cos(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._cos.call(x)
	}

	static let _sin = SingleArgFunction("sin")
	func sin(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._sin.call(x)
	}

	static let _acos = SingleArgFunction("acos")
	func acos(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._acos.call(x)
	}

	static let _asin = SingleArgFunction("asin")
	func asin(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._asin.call(x)
	}

	static let _pow = DoubleArgFunction("pow")
	func pow(_ x: SGAriphmeticExpressionTokenProtocol, _ pow: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._pow.call(x, pow)
	}

	static let _max = DoubleArgFunction("max")
	func max(_ arg1: SGAriphmeticExpressionTokenProtocol, _ arg2: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._max.call(arg1, arg2)
	}

	static let _min = DoubleArgFunction("min")
	func min(_ arg1: SGAriphmeticExpressionTokenProtocol, _ arg2: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._min.call(arg1, arg2)
	}

	static let _clamp = TripleArgFunction("clamp")
	func clamp(_ x: SGAriphmeticExpressionTokenProtocol, _ l: SGAriphmeticExpressionTokenProtocol, _ h: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._clamp.call(x, l, h)
	}

	static let _sample2D = DoubleArgFunction("texture2D")
	func sample2D(_ sampler: SGExpressionTokenProtocol, _ uv: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._sample2D.call(sampler, uv)
	}
}
