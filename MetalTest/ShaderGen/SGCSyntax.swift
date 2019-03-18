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
		let l = type(of: self) == SGCComplexExpression.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpression.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpression("\(l) + \(r)")
	}

	override func subtract(rhs: SGExpression) -> SGExpression {
		let l = type(of: self) == SGCComplexExpression.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpression.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpression("\(l) - \(r)")
	}

	override func negative() -> SGExpression {
		if type(of: self) == SGCComplexExpression.self {
			return SGCComplexExpression("-(\(self))")
		}
		return SGCComplexExpression("-\(self)")
	}

	override func multiply(rhs: SGExpression) -> SGExpression {
		let l = type(of: self) == SGCComplexExpression.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpression.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpression("\(l) * \(r)")
	}

	override func divide(rhs: SGExpression) -> SGExpression {
		let l = type(of: self) == SGCComplexExpression.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpression.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpression("\(l) / \(r)")
	}

	override func assign(rhs: SGExpression) -> SGExpression {
		if type(of: self) == SGCComplexExpression.self {
			fatalError("Invalid usage of assign operator")
		}
		return SGCComplexExpression("\(self) = \(rhs)")
	}
}

class SGCComplexExpression: SGCExpression {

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

class SGCTripleArgFunction: SGTripleArgFunction, SGFunctionProtocol {
	func call(_ args: SGExpression...) -> SGExpression {
		assert(args.count == 3)
		return SGCExpression("\(name)(\(args[0], args[1], args[2]))")
	}
}
