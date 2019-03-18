import Foundation

extension SGGLSLShaderGen: SGShaderSyntaxProtocol {
	func V(_ name: Symbol) -> SGExpression {
		return Expression(name)
	}

	func E(_ expr: String) -> SGExpression {
		return Expression(expr)
	}

	func VAR(_ p: Precision, _ t: Type, _ name: Symbol, _ value: Any) -> SGDeclaraion {
		return SGDeclaraion(create(variable: name, with: (p, t, value)))
	}

	func VAR(_ p: Precision, _ t: Type, _ name: Symbol) -> SGDeclaraion {
		return SGDeclaraion(create(variable: name, with: (p, t, nil)))
	}

	func F(_ name: Symbol) -> SGFunction {
		return SGFunction(name)
	}

	func FUNC(_ p: Precision, _ t: Type, _ name: Symbol, _ args: [(Precision, Type, Symbol)]) -> SGDeclaraion {
		return SGDeclaraion(create(func: name, with: (p, t, args)))
	}

	func C(_ float: Float) -> SGExpression {
		return Expression("\(float)")
	}

	func C(_ int: Int) -> SGExpression {
		return Expression("\(int)")
	}

	func C(_ str: String) -> SGExpression {
		return Expression("\"\(str)\"")
	}

	func P(_ expr: SGExpression) -> SGExpression {
		return ParenthesesExpression(expr as! Expression)
	}

	func L(_ lines: [SGLine]) -> SGLines {
		return Lines(lines)
	}

	func S(_ lines: [SGLine]) -> SGScope {
		return Scope(lines)
	}

	func RETURN(_ expr: SGExpression) -> SGReturnExpression{
		return ReturnExpression(expr as! Expression)
	}
}
