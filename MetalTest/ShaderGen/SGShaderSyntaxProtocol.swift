import Foundation

protocol SGShaderSyntaxProtocol {
	func V(_ name: Symbol) -> SGExpression
	func E(_ expr: String) -> SGExpression
	func VAR(_ p: Precision, _ t: Type, _ name: Symbol, _ value: Any) -> SGDeclaraion
	func VAR(_ p: Precision, _ t: Type, _ name: Symbol) -> SGDeclaraion
	func F(_ name: Symbol) -> SGFunction
	func FUNC(_ p: Precision, _ t: Type, _ name: Symbol, _ args: [(Precision, Type, Symbol)]) -> SGDeclaraion
	func C(_ float: Float) -> SGExpression
	func C(_ int: Int) -> SGExpression
	func C(_ str: String) -> SGExpression
	func P(_ expr: SGExpression) -> SGExpression
	func L(_ lines: [SGLine]) -> SGLines
	func S(_ lines: [SGLine]) -> SGScope
	func RETURN(_ expr: SGExpression) -> SGReturnExpression
}
