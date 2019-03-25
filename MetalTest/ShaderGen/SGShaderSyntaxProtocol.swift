import Foundation

protocol SGShaderSyntaxProtocol {
	func V(_ name: Symbol) -> SGExpressionTokenProtocol
	func VV(_ name: Symbol) -> SGVectorExpressionTokenProtocol
	func E(_ expr: String) -> SGExpressionTokenProtocol
	func VAR(_ p: Precision, _ t: Type, _ name: Symbol, _ value: Any) -> SGDeclaraionToken
	func VAR(_ p: Precision, _ t: Type, _ name: Symbol) -> SGDeclaraionToken
	func F(_ name: Symbol) -> SGFunctionToken
	func FUNC(_ p: Precision, _ t: Type, _ name: Symbol, _ args: [(Precision, Type, Symbol)]) -> SGFunctionDeclarationTokenProtocol

	func C(_ float: Float) -> SGExpressionTokenProtocol
	func C(_ int: Int) -> SGExpressionTokenProtocol
	func C(_ str: String) -> SGExpressionTokenProtocol

	func CV2(_ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func CV3(_ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol, _ z: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func CV4(xyz: SGExpressionTokenProtocol, w: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func CV4(_ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol, _ z: SGExpressionTokenProtocol, _ w: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol

	func P(_ expr: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func L(_ lines: [SGTokenProtocol]) -> SGLinesProtocol
	func S(_ lines: [SGTokenProtocol]) -> SGScopeProtocol
	func RETURN(_ expr: SGExpressionTokenProtocol) -> SGReturnExpressionTokenProtocol

	var SGPosition: SGVectorExpressionTokenProtocol { get }
	var SGFragPosition: SGVectorExpressionTokenProtocol { get }
	var SGFragColor: SGVectorExpressionTokenProtocol { get }
}
