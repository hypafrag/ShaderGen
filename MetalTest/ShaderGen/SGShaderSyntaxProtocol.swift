import Foundation

enum SGShaderValueType {
	case Variable
	case VertexAttribute
	case FragmentAttribute
	case Sampler
}

protocol SGShaderSyntaxProtocol {
	var shaderSymbols: [SGSymbol: SGShaderValueType] { get }

	func V(_ name: SGSymbol) -> SGAriphmeticExpressionTokenProtocol
	func V(_ name: SGSymbol, _ type: SGShaderValueType) -> SGAriphmeticExpressionTokenProtocol
	func VV(_ name: SGSymbol) -> SGVectorExpressionTokenProtocol
	func VV(_ name: SGSymbol, _ type: SGShaderValueType) -> SGVectorExpressionTokenProtocol
	func E(_ expr: String) -> SGAriphmeticExpressionTokenProtocol
	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ value: Any) -> SGDeclaraionToken
	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol) -> SGDeclaraionToken
	func F(_ name: SGSymbol) -> SGFunctionProtocol
	func FUNC(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ args: [(SGPrecision, SGType, SGSymbol)]) -> SGFunctionDeclarationTokenProtocol

	func SAM(_ name: SGSymbol) -> SGExpressionTokenProtocol

	func C(_ float: Float) -> SGAriphmeticExpressionTokenProtocol
	func C(_ double: Double) -> SGAriphmeticExpressionTokenProtocol
	func C(_ int: Int) -> SGAriphmeticExpressionTokenProtocol
	func C(_ str: String) -> SGAriphmeticExpressionTokenProtocol

	func CV2(_ p: SGPrecision, _ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func CV3(_ p: SGPrecision, _ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol, _ z: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func CV4(_ p: SGPrecision, xyz: SGAriphmeticExpressionTokenProtocol, w: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func CV4(_ p: SGPrecision, _ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol, _ z: SGAriphmeticExpressionTokenProtocol, _ w: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol

	func P(_ expr: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func L(_ lines: [SGTokenProtocol]) -> SGLinesProtocol
	func S(_ lines: [SGTokenProtocol]) -> SGScopeProtocol

	func IF(_ expr: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol) -> SGLinesProtocol
	func IF(_ expr: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol, ELSE elseScope: SGScopeProtocol) -> SGLinesProtocol
	func FOR(times: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol) -> SGLinesProtocol

	func RETURN(_ expr: SGAriphmeticExpressionTokenProtocol) -> SGReturnExpressionTokenProtocol

	var SGPosition: SGVectorExpressionTokenProtocol { get }
	var SGFragPosition: SGVectorExpressionTokenProtocol { get }
	var SGFragColor: SGVectorExpressionTokenProtocol { get }
}
