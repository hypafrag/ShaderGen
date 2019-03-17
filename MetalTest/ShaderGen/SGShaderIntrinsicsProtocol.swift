import Foundation

protocol SGShaderIntrinsicsProtocol {
	func cos(_ x: SGExpression) -> SGExpression
	func sin(_ x: SGExpression) -> SGExpression
	func acos(_ x: SGExpression) -> SGExpression
	func asin(_ x: SGExpression) -> SGExpression
	func pow(_ x: SGExpression, _ pow: SGExpression) -> SGExpression

	func min(_ arg1: SGExpression, _ arg2: SGExpression) -> SGExpression
	func max(_ arg1: SGExpression, _ arg2: SGExpression) -> SGExpression

	func clamp(_ x: SGExpression, _ l: SGExpression, _ h: SGExpression) -> SGExpression
}
