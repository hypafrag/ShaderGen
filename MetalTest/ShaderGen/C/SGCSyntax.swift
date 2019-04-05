import Foundation

protocol SGCExpressionTokenProtocol: SGAriphmeticExpressionTokenProtocol {

}

class SGCReturnExpressionToken: SGReturnExpressionTokenProtocol {
	private let expr: SGCExpressionToken

	init(_ expr: SGCExpressionToken) {
		self.expr = expr
	}

	var description: String {
		return "return \(expr)"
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
	func call(_ args: SGExpressionTokenProtocol...) -> SGAriphmeticExpressionTokenProtocol {
		assert(args.count == 1)
		return SGCExpressionToken("\(name)(\(args[0]))")
	}
}

class SGCDoubleArgFunction: SGDoubleArgFunction, SGFunctionProtocol {
	func call(_ args: SGExpressionTokenProtocol...) -> SGAriphmeticExpressionTokenProtocol {
		assert(args.count == 2)
		return SGCExpressionToken("\(name)(\(args[0]), \(args[1]))")
	}
}

class SGCTripleArgFunction: SGTripleArgFunction, SGFunctionProtocol {
	func call(_ args: SGExpressionTokenProtocol...) -> SGAriphmeticExpressionTokenProtocol {
		assert(args.count == 3)
		return SGCExpressionToken("\(name)(\(args[0]), \(args[1]), \(args[2]))")
	}
}
