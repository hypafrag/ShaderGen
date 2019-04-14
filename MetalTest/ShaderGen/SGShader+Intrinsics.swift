import Foundation

extension SGShader: SGShaderIntrinsicsProtocol {
	func length(_ v: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.length(v)
	}

	func normalize(_ v: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.normalize(v)
	}

	func abs(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.abs(x)
	}

	func smoothstep(_ e1: SGAriphmeticExpressionTokenProtocol, _ e2: SGAriphmeticExpressionTokenProtocol, _ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.smoothstep(e1, e2, x)
	}

	func cos(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.cos(x)
	}

	func sin(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.sin(x)
	}

	func tan(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.tan(x)
	}

	func acos(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.acos(x)
	}

	func asin(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.asin(x)
	}

	func pow(_ x: SGAriphmeticExpressionTokenProtocol, _ pow: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.pow(x, pow)
	}

	func min(_ arg1: SGAriphmeticExpressionTokenProtocol, _ arg2: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.min(arg1, arg2)
	}

	func max(_ arg1: SGAriphmeticExpressionTokenProtocol, _ arg2: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.max(arg1, arg2)
	}

	func mix(_ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol, _ a: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.mix(x, y, a)
	}

	func clamp(_ x: SGAriphmeticExpressionTokenProtocol, _ l: SGAriphmeticExpressionTokenProtocol, _ h: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.clamp(x, l, h)
	}

	func sample2D(_ sampler: SGExpressionTokenProtocol, _ uv: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.sample2D(sampler, uv)
	}
}
