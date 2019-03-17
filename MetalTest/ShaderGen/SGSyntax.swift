import Foundation

infix operator <^>: AssignmentPrecedence

class SGExpression {
	private let expr: String

	init(_ expr: String) {
		self.expr = expr
	}

	static func +(lhs: SGExpression, rhs: SGExpression) -> SGExpression {
		return lhs.add(rhs: rhs)
	}

	static func -(lhs: SGExpression, rhs: SGExpression) -> SGExpression {
		return lhs.subtract(rhs: rhs)
	}

	static prefix func -(rhs: SGExpression) -> SGExpression {
		return rhs.negative()
	}

	static func *(lhs: SGExpression, rhs: SGExpression) -> SGExpression {
		return lhs.multiply(rhs: rhs)
	}

	static func /(lhs: SGExpression, rhs: SGExpression) -> SGExpression {
		return lhs.divide(rhs: rhs)
	}

	static func ^(lhs: SGExpression, rhs: SGExpression) -> SGExpression {
		return lhs.assign(rhs: rhs)
	}

	func add(rhs: SGExpression) -> SGExpression {
		fatalError("Not implemented")
	}

	func subtract(rhs: SGExpression) -> SGExpression {
		fatalError("Not implemented")
	}

	func negative() -> SGExpression {
		fatalError("Not implemented")
	}

	func multiply(rhs: SGExpression) -> SGExpression {
		fatalError("Not implemented")
	}

	func divide(rhs: SGExpression) -> SGExpression {
		fatalError("Not implemented")
	}

	func assign(rhs: SGExpression) -> SGExpression {
		fatalError("Not implemented")
	}
}

protocol SGShaderLine: CustomStringConvertible {

}

extension SGExpression: SGShaderLine {
	var description: String {
		return expr
	}
}

class SGDeclaraion: SGShaderLine {
	private let decl: String

	init(_ decl: String) {
		self.decl = decl
	}

	var description: String {
		return decl
	}
}

class SGReturnExpression: SGShaderLine {
	init(_ expr: SGExpression) {

	}

	var description: String {
		fatalError("Not implemented")
	}
}

protocol SGFunctionProtocol {
	func call(_ args: SGExpression...) -> SGExpression
}

class SGFunction {
	internal let name: Symbol

	init(_ name: Symbol) {
		self.name = name
	}
}

class SGSingleArgFunction: SGFunction {

}

class SGDoubleArgFunction: SGFunction {

}

class SGTripleArgFunction: SGFunction {

}
