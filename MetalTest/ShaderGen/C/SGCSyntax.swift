import Foundation

protocol SGCExpressionTokenProtocol: SGAriphmeticExpressionTokenProtocol {

}

class SGCReturnExpressionToken: SGReturnExpressionTokenProtocol {
	private let expr: SGCExpressionToken

	init(_ expr: SGCExpressionToken) {
		self.expr = expr
	}

	var description: String {
		return string(for: nil)
	}

	func string(for scope: SGScopeId?) -> String {
		return "return \(expr)"
	}
}

class SGCExpressionToken: SGCExpressionTokenProtocol {
	var description: String {
		return string(for: nil)
	}

	func string(for scope: SGScopeId?) -> String {
		return expr
	}

	private let expr: String

	init(_ expr: String) {
		self.expr = expr
	}
}

class SGCVectorExpressionToken: SGVectorExpressionTokenProtocol, SGCExpressionTokenProtocol {
	var description: String {
		return string(for: nil)
	}

	func string(for scope: SGScopeId?) -> String {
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
	override func string(for scope: SGScopeId?) -> String {
		return "{\n\(SGCLines.linesToString(lines, in: scope))}"
	}
}

class SGCLines: SGLinesProtocol {
	fileprivate let lines: [SGTokenProtocol]

	init(_ lines: [SGTokenProtocol]) {
		self.lines = lines
	}

	fileprivate static func linesToString(_ lines: [SGTokenProtocol], in scope: SGScopeId? = nil) -> String {
		return lines.map {
			$0 is SGScopeProtocol || $0 is SGFunctionDeclarationTokenProtocol || $0 is SGControlStructureTokenProtocol || $0 is SGLinesProtocol
				? "\($0.string(for: scope))\n"
				: "\($0.string(for: scope));\n"
			}.joined()
	}

	var description: String {
		return string(for: nil)
	}

	func string(for scope: SGScopeId?) -> String {
		return SGCLines.linesToString(lines, in: scope)
	}
}

class SGCFunctionToken: SGFunctionProtocol {
	func call(_ args: SGExpressionTokenProtocol...) -> SGAriphmeticExpressionTokenProtocol {
		return SGCExpressionToken("\(name)(\(args.map{$0.string(for: nil)}.joined(separator: ", ")))")
	}

	internal let name: SGSymbol

	init(_ name: SGSymbol) {
		self.name = name
	}

	var description: String {
		return string(for: nil)
	}

	func string(for scope: SGScopeId?) -> String {
		return name
	}
}

class SGCSingleArgFunction: SGCFunctionToken, SGSingleArgFunctionProtocol {
	override func call(_ args: SGExpressionTokenProtocol...) -> SGAriphmeticExpressionTokenProtocol {
		assert(args.count == 1)
		return SGCExpressionToken("\(name)(\(args[0]))")
	}
}

class SGCDoubleArgFunction: SGCFunctionToken, SGDoubleArgFunctionProtocol {
	override func call(_ args: SGExpressionTokenProtocol...) -> SGAriphmeticExpressionTokenProtocol {
		assert(args.count == 2)
		return SGCExpressionToken("\(name)(\(args[0]), \(args[1]))")
	}
}

class SGCTripleArgFunction: SGCFunctionToken, SGTripleArgFunctionProtocol {
	override func call(_ args: SGExpressionTokenProtocol...) -> SGAriphmeticExpressionTokenProtocol {
		assert(args.count == 3)
		return SGCExpressionToken("\(name)(\(args[0]), \(args[1]), \(args[2]))")
	}
}

class SGCControlStructureToken: SGControlStructureTokenProtocol {
	private let token: String

	init(_ token: String) {
		self.token = token
	}

	var description: String {
		return string(for: nil)
	}

	func string(for scope: SGScopeId?) -> String {
		return token
	}
}

class SGCSyntax {
	static func IF(_ expr: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol) -> SGLinesProtocol {
		return SGCLines([
			SGCControlStructureToken("if (\(expr))"),
			scope
		])
	}

	static func IF(_ expr: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol, ELSE elseScope: SGScopeProtocol) -> SGLinesProtocol {
		return SGCLines([
			SGCControlStructureToken("if (\(expr))"),
			scope,
			SGCControlStructureToken("else"),
			elseScope
		])
	}

	static func FOR(times: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol) -> SGLinesProtocol {
		return SGCLines([
			SGCControlStructureToken("for (int i = 0; i < \(times); i++)"),
			scope
		])
	}
}
