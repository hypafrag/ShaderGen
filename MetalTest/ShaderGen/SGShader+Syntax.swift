import Foundation

extension SGShader: SGShaderSyntaxProtocol {
	func V(_ name: SGSymbol) -> SGExpressionTokenProtocol {
		return generator.V(name)
	}

	func VV(_ name: SGSymbol) -> SGVectorExpressionTokenProtocol {
		return generator.VV(name)
	}

	func E(_ expr: String) -> SGExpressionTokenProtocol {
		return generator.E(expr)
	}

	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ value: Any) -> SGDeclaraionToken {
		return generator.VAR(p, t, name, value)
	}

	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol) -> SGDeclaraionToken {
		return generator.VAR(p, t, name)
	}

	func F(_ name: SGSymbol) -> SGFunctionToken {
		return generator.F(name)
	}

	func FUNC(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ args: [(SGPrecision, SGType, SGSymbol)]) -> SGFunctionDeclarationTokenProtocol {
		return generator.FUNC(p, t, name, args)
	}

	func C(_ float: Float) -> SGExpressionTokenProtocol {
		return generator.C(float)
	}

	func C(_ int: Int) -> SGExpressionTokenProtocol {
		return generator.C(int)
	}

	func C(_ str: String) -> SGExpressionTokenProtocol {
		return generator.C(str)
	}

	func CV2(_ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.CV2(x, y)
	}

	func CV3(_ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol, _ z: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.CV3(x, y, z)
	}

	func CV4(xyz: SGExpressionTokenProtocol, w: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.CV4(xyz:xyz, w:w)
	}

	func CV4(_ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol, _ z: SGExpressionTokenProtocol, _ w: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.CV4(x, y, z, w)
	}


	func P(_ expr: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return generator.P(expr)
	}

	func L(_ lines: [SGTokenProtocol]) -> SGLinesProtocol {
		return generator.L(lines)
	}

	func S(_ lines: [SGTokenProtocol]) -> SGScopeProtocol {
		return generator.S(lines)
	}

	func RETURN(_ expr: SGExpressionTokenProtocol) -> SGReturnExpressionTokenProtocol {
		return generator.RETURN(expr)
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
