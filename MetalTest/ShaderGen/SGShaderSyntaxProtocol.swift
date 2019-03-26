import Foundation

protocol SGShaderSyntaxProtocol {
	func V(_ name: SGSymbol) -> SGExpressionTokenProtocol
	func VV(_ name: SGSymbol) -> SGVectorExpressionTokenProtocol
	func E(_ expr: String) -> SGExpressionTokenProtocol
	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ value: Any) -> SGDeclaraionToken
	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol) -> SGDeclaraionToken
	func F(_ name: SGSymbol) -> SGFunctionToken
	func FUNC(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ args: [(SGPrecision, SGType, SGSymbol)]) -> SGFunctionDeclarationTokenProtocol

	func C(_ float: Float) -> SGExpressionTokenProtocol
	func C(_ int: Int) -> SGExpressionTokenProtocol
	func C(_ str: String) -> SGExpressionTokenProtocol

	func CV2(_ p: SGPrecision, _ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func CV3(_ p: SGPrecision, _ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol, _ z: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func CV4(_ p: SGPrecision, xyz: SGExpressionTokenProtocol, w: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func CV4(_ p: SGPrecision, _ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol, _ z: SGExpressionTokenProtocol, _ w: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol

	func P(_ expr: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func L(_ lines: [SGTokenProtocol]) -> SGLinesProtocol
	func S(_ lines: [SGTokenProtocol]) -> SGScopeProtocol
	func RETURN(_ expr: SGExpressionTokenProtocol) -> SGReturnExpressionTokenProtocol

	var SGPosition: SGVectorExpressionTokenProtocol { get }
	var SGFragPosition: SGVectorExpressionTokenProtocol { get }
	var SGFragColor: SGVectorExpressionTokenProtocol { get }
}
