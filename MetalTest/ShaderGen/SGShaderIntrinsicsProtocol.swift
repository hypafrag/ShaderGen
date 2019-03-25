import Foundation

protocol SGShaderIntrinsicsProtocol {
	func length(_ v: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func abs(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol

	func cos(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func sin(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func acos(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func asin(_ x: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func pow(_ x: SGExpressionTokenProtocol, _ pow: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol

	func min(_ arg1: SGExpressionTokenProtocol, _ arg2: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func max(_ arg1: SGExpressionTokenProtocol, _ arg2: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol

	func clamp(_ x: SGExpressionTokenProtocol, _ l: SGExpressionTokenProtocol, _ h: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
}
