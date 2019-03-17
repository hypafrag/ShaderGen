import Foundation

class SGCReturnExpression: SGReturnExpression {
	private let expr: SGCExpression

	init(_ expr: SGCExpression) {
		self.expr = expr
		super.init(expr)
	}

	override var description: String {
		return "return \(expr)"
	}
}

class SGCExpression: SGExpression {
	override func add(rhs: SGExpression) -> SGExpression {
		return SGCExpression("\(self) + \(rhs)")
	}

	override func subtract(rhs: SGExpression) -> SGExpression {
		return SGCExpression("\(self) - \(rhs)")
	}

	override func negative() -> SGExpression {
		return SGCExpression("-\(self)")
	}

	override func multiply(rhs: SGExpression) -> SGExpression {
		return SGCExpression("\(self) * \(rhs)")
	}

	override func divide(rhs: SGExpression) -> SGExpression {
		return SGCExpression("\(self) / \(rhs)")
	}

	override func assign(rhs: SGExpression) -> SGExpression {
		return SGCExpression("\(self) = \(rhs)")
	}
}

class SGCParenthesesExpression: SGCExpression {
	init(_ expr: SGCExpression) {
		super.init("(\(expr))")
	}
}

class SGCSingleArgFunction: SGSingleArgFunction, SGFunctionProtocol {
	func call(_ args: SGExpression...) -> SGExpression {
		assert(args.count == 1)
		return SGCExpression("\(name)(\(args[0]))")
	}
}

class SGCDoubleArgFunction: SGDoubleArgFunction, SGFunctionProtocol {
	func call(_ args: SGExpression...) -> SGExpression {
		assert(args.count == 2)
		return SGCExpression("\(name)(\(args[0], args[1]))")
	}
}

class SGCTripleArgFunction: SGDoubleArgFunction, SGFunctionProtocol {
	func call(_ args: SGExpression...) -> SGExpression {
		assert(args.count == 3)
		return SGCExpression("\(name)(\(args[0], args[1], args[2]))")
	}
}
