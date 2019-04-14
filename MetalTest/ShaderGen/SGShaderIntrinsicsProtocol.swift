import Foundation

protocol SGShaderIntrinsicsProtocol {
	func length(_ v: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func normalize(_ v: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func abs(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol

	func smoothstep(_ e1: SGAriphmeticExpressionTokenProtocol, _ e2: SGAriphmeticExpressionTokenProtocol, _ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol

	func cos(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func sin(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func tan(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func acos(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func asin(_ x: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func pow(_ x: SGAriphmeticExpressionTokenProtocol, _ pow: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol

	func min(_ arg1: SGAriphmeticExpressionTokenProtocol, _ arg2: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func max(_ arg1: SGAriphmeticExpressionTokenProtocol, _ arg2: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol

	func mix(_ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol, _ a: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol

	func clamp(_ x: SGAriphmeticExpressionTokenProtocol, _ l: SGAriphmeticExpressionTokenProtocol, _ h: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol

	func sample2D(_ sampler: SGExpressionTokenProtocol, _ uv: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
}
