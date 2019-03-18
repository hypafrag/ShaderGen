import Foundation

extension SGShader: SGShaderSyntaxProtocol {
	func V(_ name: Symbol) -> SGExpression {
		return generator.V(name)
	}

	func E(_ expr: String) -> SGExpression {
		return generator.E(expr)
	}

	func VAR(_ p: Precision, _ t: Type, _ name: Symbol, _ value: Any) -> SGDeclaraion {
		return generator.VAR(p, t, name, value)
	}

	func VAR(_ p: Precision, _ t: Type, _ name: Symbol) -> SGDeclaraion {
		return generator.VAR(p, t, name)
	}

	func F(_ name: Symbol) -> SGFunction {
		return generator.F(name)
	}

	func FUNC(_ p: Precision, _ t: Type, _ name: Symbol, _ args: [(Precision, Type, Symbol)]) -> SGDeclaraion {
		return generator.FUNC(p, t, name, args)
	}

	func C(_ float: Float) -> SGExpression {
		return generator.C(float)
	}

	func C(_ int: Int) -> SGExpression {
		return generator.C(int)
	}

	func C(_ str: String) -> SGExpression {
		return generator.C(str)
	}

	func P(_ expr: SGExpression) -> SGExpression {
		return generator.P(expr)
	}

	func L(_ lines: [SGLine]) -> SGLines {
		return generator.L(lines)
	}

	func S(_ lines: [SGLine]) -> SGScope {
		return generator.S(lines)
	}

	func RETURN(_ expr: SGExpression) -> SGReturnExpression {
		return generator.RETURN(expr)
	}
}
