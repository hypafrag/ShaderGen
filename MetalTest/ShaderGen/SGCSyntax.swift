import Foundation

class SGCReturnExpressionToken: SGReturnExpressionTokenProtocol {
	private let expr: SGCExpressionToken

	init(_ expr: SGCExpressionToken) {
		self.expr = expr
	}

	var description: String {
		return "return \(expr)"
	}
}

protocol SGCExpressionTokenProtocol: SGExpressionTokenProtocol {

}

extension SGCExpressionTokenProtocol {
	func add(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) + \(r)")
	}

	func subtract(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) - \(r)")
	}

	func negative() -> SGExpressionTokenProtocol {
		if type(of: self) == SGCComplexExpressionToken.self {
			return SGCComplexExpressionToken("-(\(self))")
		}
		return SGCComplexExpressionToken("-\(self)")
	}

	func multiply(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) * \(r)")
	}

	func divide(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) / \(r)")
	}

	func assign(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		if type(of: self) == SGCComplexExpressionToken.self {
			fatalError("Invalid usage of assign operator")
		}
		return SGCComplexExpressionToken("\(self) = \(rhs)")
	}
}

class SGCExpressionToken: SGCExpressionTokenProtocol {
	var description: String {
		return expr
	}

	private let expr: String

	init(_ expr: String) {
		self.expr = expr
	}
}

class SGCVectorExpressionToken: SGVectorExpressionTokenProtocol, SGCExpressionTokenProtocol {
	var description: String {
		return expr
	}

	private let expr: String

	init(_ expr: String) {
		self.expr = expr
	}

	var x: SGExpressionTokenProtocol {
		return SGCExpressionToken("\(self).x")
	}

	var y: SGExpressionTokenProtocol {
		return SGCExpressionToken("\(self).y")
	}

	var z: SGExpressionTokenProtocol {
		return SGCExpressionToken("\(self).z")
	}

	var w: SGExpressionTokenProtocol {
		return SGCExpressionToken("\(self).w")
	}

	var xy: SGVector2ExpressionTokenProtocol {
		return SGCVectorExpressionToken("\(self).xy")
	}

	var yx: SGVector2ExpressionTokenProtocol {
		return SGCVectorExpressionToken("\(self).yx")
	}
}

class SGCComplexExpressionToken: SGCExpressionToken {

}

class SGCParenthesesExpression: SGCExpressionToken {
	init(_ expr: SGCExpressionToken) {
		super.init("(\(expr))")
	}
}

class SGCScope: SGCLines, SGScopeProtocol {
	override var description: String {
		return "{\n\(SGCLines.linesToString(lines))}"
	}
}

class SGCLines: SGLinesProtocol {
	fileprivate let lines: [SGTokenProtocol]

	init(_ lines: [SGTokenProtocol]) {
		self.lines = lines
	}

	fileprivate static func linesToString(_ lines: [SGTokenProtocol]) -> String {
		return lines.map {
			$0 is SGScopeProtocol || $0 is SGFunctionDeclarationTokenProtocol
				? "\($0.description)\n"
				: "\($0.description);\n"
			}.joined()
	}

	var description: String {
		return SGCLines.linesToString(lines)
	}
}

class SGCSingleArgFunction: SGSingleArgFunction, SGFunctionProtocol {
	func call(_ args: SGExpressionTokenProtocol...) -> SGExpressionTokenProtocol {
		assert(args.count == 1)
		return SGCExpressionToken("\(name)(\(args[0]))")
	}
}

class SGCDoubleArgFunction: SGDoubleArgFunction, SGFunctionProtocol {
	func call(_ args: SGExpressionTokenProtocol...) -> SGExpressionTokenProtocol {
		assert(args.count == 2)
		return SGCExpressionToken("\(name)(\(args[0]), \(args[1]))")
	}
}

class SGCTripleArgFunction: SGTripleArgFunction, SGFunctionProtocol {
	func call(_ args: SGExpressionTokenProtocol...) -> SGExpressionTokenProtocol {
		assert(args.count == 3)
		return SGCExpressionToken("\(name)(\(args[0]), \(args[1]), \(args[2]))")
	}
}
