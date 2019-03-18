import Foundation

infix operator <<<>: AssignmentPrecedence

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

	static func <<(lhs: SGExpression, rhs: SGExpression) -> SGExpression {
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

protocol SGLine: CustomStringConvertible {

}

extension SGExpression: SGLine {
	var description: String {
		return expr
	}
}

class SGDeclaraion: SGLine {
	private let decl: String

	init(_ decl: String) {
		self.decl = decl
	}

	var description: String {
		return decl
	}
}

class SGReturnExpression: SGLine {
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

class SGLines: SGLine {
	internal let lines: [SGLine]

	init(_ lines: [SGLine]) {
		self.lines = lines
	}

	var description: String {
		fatalError("Not implemented")
	}
}

class SGScope: SGLines {

}

class SGCLines: SGLines {
	static func linesToString(_ lines: [SGLine]) -> String {
		return lines.map {
			type(of: $0) == SGScope.self
				? "\($0.description)\n"
				: "\($0.description);\n"
			}.joined()
	}

	override var description: String {
		return SGCLines.linesToString(lines)
	}
}

class SGCScope: SGScope {
	override var description: String {
		return "{\n\(SGCLines.linesToString(lines))}"
	}
}

class SGSingleArgFunction: SGFunction {

}

class SGDoubleArgFunction: SGFunction {

}

class SGTripleArgFunction: SGFunction {

}

typealias SGFunctionDefinition = (SGDeclaraion, SGScope)
