import Foundation

extension SGGLSLShaderGen: SGShaderIntrinsicsProtocol {
	private static let _length = SingleArgFunction("length")
	func length(_ v: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._length.call(v)
	}

	private static let _normalize = SingleArgFunction("normalize")
	func normalize(_ v: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._normalize.call(v)
	}

	private static let _abs = SingleArgFunction("abs")
	func abs(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._abs.call(x)
	}

	private static let _smoothstep = TripleArgFunction("smoothstep")
	func smoothstep(_ e1: SGAriphmeticExpressionTokenProtocol, _ e2: SGAriphmeticExpressionTokenProtocol, _ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._smoothstep.call(e1, e2, x)
	}

	private static let _cos = SingleArgFunction("cos")
	func cos(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._cos.call(x)
	}

	private static let _sin = SingleArgFunction("sin")
	func sin(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._sin.call(x)
	}

	private static let _tan = SingleArgFunction("tan")
	func tan(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._tan.call(x)
	}

	private static let _acos = SingleArgFunction("acos")
	func acos(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._acos.call(x)
	}

	private static let _asin = SingleArgFunction("asin")
	func asin(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._asin.call(x)
	}

	private static let _pow = DoubleArgFunction("pow")
	func pow(_ x: SGAriphmeticExpressionTokenProtocol, _ pow: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._pow.call(x, pow)
	}

	private static let _max = DoubleArgFunction("max")
	func max(_ arg1: SGAriphmeticExpressionTokenProtocol, _ arg2: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._max.call(arg1, arg2)
	}

	private static let _min = DoubleArgFunction("min")
	func min(_ arg1: SGAriphmeticExpressionTokenProtocol, _ arg2: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._min.call(arg1, arg2)
	}

	private static let _mix = TripleArgFunction("mix")
	func mix(_ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol, _ a: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._mix.call(x, y, a)
	}

	private static let _clamp = TripleArgFunction("clamp")
	func clamp(_ x: SGAriphmeticExpressionTokenProtocol, _ l: SGAriphmeticExpressionTokenProtocol, _ h: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._clamp.call(x, l, h)
	}

	private static let _sample2D = DoubleArgFunction("texture2D")
	func sample2D(_ sampler: SGExpressionTokenProtocol, _ uv: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return SGGLSLShaderGen._sample2D.call(sampler, uv)
	}
}
