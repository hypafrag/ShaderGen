import Foundation

extension SGShader: SGShaderSyntaxProtocol {
	var shaderSymbols: [SGSymbol: SGShaderValueType] {
		var result: [SGSymbol: SGShaderValueType] = [:]
		for (symbol, _) in vertexIn() {
			result[symbol] = .VertexAttribute
		}
		return result
	}

	func V(_ name: SGSymbol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.V(name)
	}

	func V(_ name: SGSymbol, _ type: SGShaderValueType) -> SGAriphmeticExpressionTokenProtocol {
		return generator.V(name, type)
	}

	func VV(_ name: SGSymbol) -> SGVectorExpressionTokenProtocol {
		return generator.VV(name)
	}

	func VV(_ name: SGSymbol, _ type: SGShaderValueType) -> SGVectorExpressionTokenProtocol {
		return generator.VV(name, type)
	}

	func E(_ expr: String) -> SGAriphmeticExpressionTokenProtocol {
		return generator.E(expr)
	}

	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ value: Any) -> SGDeclaraionToken {
		return generator.VAR(p, t, name, value)
	}

	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol) -> SGDeclaraionToken {
		return generator.VAR(p, t, name)
	}

	func SAM(_ name: SGSymbol) -> SGExpressionTokenProtocol {
		return generator.SAM(name)
	}

	func F(_ name: SGSymbol) -> SGFunctionProtocol {
		return generator.F(name)
	}

	func FUNC(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ args: [(SGPrecision, SGType, SGSymbol)]) -> SGFunctionDeclarationTokenProtocol {
		return generator.FUNC(p, t, name, args)
	}

	func C(_ float: Float) -> SGAriphmeticExpressionTokenProtocol {
		return generator.C(float)
	}

	func C(_ double: Double) -> SGAriphmeticExpressionTokenProtocol {
		return generator.C(double)
	}

	func C(_ int: Int) -> SGAriphmeticExpressionTokenProtocol {
		return generator.C(int)
	}

	func C(_ str: String) -> SGAriphmeticExpressionTokenProtocol {
		return generator.C(str)
	}

	func CV2(_ p: SGPrecision, _ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.CV2(p, x, y)
	}

	func CV3(_ p: SGPrecision, _ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol, _ z: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.CV3(p, x, y, z)
	}

	func CV4(_ p: SGPrecision, xyz: SGAriphmeticExpressionTokenProtocol, w: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.CV4(p, xyz:xyz, w:w)
	}

	func CV4(_ p: SGPrecision, _ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol, _ z: SGAriphmeticExpressionTokenProtocol, _ w: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.CV4(p, x, y, z, w)
	}

	func P(_ expr: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return generator.P(expr)
	}

	func L(_ lines: [SGTokenProtocol]) -> SGLinesProtocol {
		return generator.L(lines)
	}

	func S(_ lines: [SGTokenProtocol]) -> SGScopeProtocol {
		return generator.S(lines)
	}

	func RETURN(_ expr: SGAriphmeticExpressionTokenProtocol) -> SGReturnExpressionTokenProtocol {
		return generator.RETURN(expr)
	}

	func IF(_ expr: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol) -> SGLinesProtocol {
		return generator.IF(expr, scope)
	}

	func IF(_ expr: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol, ELSE elseScope: SGScopeProtocol) -> SGLinesProtocol {
		return generator.IF(expr, scope, ELSE: elseScope)
	}

	func FOR(times: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol) -> SGLinesProtocol {
		return generator.FOR(times: times, scope)
	}

	var SGPosition: SGVectorExpressionTokenProtocol {
		return generator.SGPosition
	}

	var SGFragPosition: SGVectorExpressionTokenProtocol {
		return generator.SGFragPosition
	}

	var SGFragColor: SGVectorExpressionTokenProtocol {
		return generator.SGFragColor
	}
}
