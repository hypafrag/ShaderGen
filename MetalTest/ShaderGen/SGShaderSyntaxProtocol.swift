import Foundation

protocol SGShaderSyntaxProtocol {
	func V(_ name: Symbol) -> SGExpression
	func E(_ expr: String) -> SGExpression
	func VAR(_ p: Precision, _ t: Type, _ name: Symbol, _ value: Any?) -> SGDeclaraion
	func C(_ float: Float) -> SGExpression
	func C(_ int: Int) -> SGExpression
	func C(_ str: String) -> SGExpression
	func P(_ expr: SGExpression) -> SGExpression
	func RETURN(_ expr: SGExpression) -> SGReturnExpression
}
