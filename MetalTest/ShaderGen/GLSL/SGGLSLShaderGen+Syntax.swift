import Foundation

extension SGGLSLShaderGen: SGShaderSyntaxProtocol {
	func V(_ name: Symbol) -> SGExpression {
		return Expression(name)
	}

	func E(_ expr: String) -> SGExpression {
		return Expression(expr)
	}

	func VAR(_ p: Precision, _ t: Type, _ name: Symbol, _ value: Any? = nil) -> SGDeclaraion {
		return SGDeclaraion(create(variable: name, with: (p, t, value)))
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

	func RETURN(_ expr: SGExpression) -> SGReturnExpression{
		return ReturnExpression(expr as! Expression)
	}
}
