import Foundation

protocol SGExpressionTokenProtocol: SGTokenProtocol {
	func add(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func subtract(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func negative() -> SGExpressionTokenProtocol
	func multiply(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func divide(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
	func assign(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol
}

func +(lhs: SGExpressionTokenProtocol, rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
	return lhs.add(rhs: rhs)
}

func -(lhs: SGExpressionTokenProtocol, rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
	return lhs.subtract(rhs: rhs)
}

prefix func -(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
	return rhs.negative()
}

func *(lhs: SGExpressionTokenProtocol, rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
	return lhs.multiply(rhs: rhs)
}

func /(lhs: SGExpressionTokenProtocol, rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
	return lhs.divide(rhs: rhs)
}

infix operator <-: AssignmentPrecedence
func <-(lhs: SGExpressionTokenProtocol, rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
	return lhs.assign(rhs: rhs)
}

protocol SGVector2ExpressionTokenProtocol: SGExpressionTokenProtocol {
	var x: SGExpressionTokenProtocol { get }
	var y: SGExpressionTokenProtocol { get }
	var xy: SGVector2ExpressionTokenProtocol { get }
	var yx: SGVector2ExpressionTokenProtocol { get }
}

protocol SGVector3ExpressionTokenProtocol: SGVector2ExpressionTokenProtocol {
	var z: SGExpressionTokenProtocol { get }
}

protocol SGVector4ExpressionTokenProtocol: SGVector3ExpressionTokenProtocol {
	var w: SGExpressionTokenProtocol { get }
}

protocol SGVectorExpressionTokenProtocol: SGVector4ExpressionTokenProtocol {

}

protocol SGTokenProtocol: CustomStringConvertible {

}

class SGDeclaraionToken: SGTokenProtocol {
	private let decl: String

	init(_ decl: String) {
		self.decl = decl
	}

	var description: String {
		return decl
	}
}

protocol SGFunctionDeclarationTokenProtocol: SGTokenProtocol {

}

protocol SGReturnExpressionTokenProtocol: SGTokenProtocol {

}

protocol SGFunctionProtocol {
	func call(_ args: SGExpressionTokenProtocol...) -> SGExpressionTokenProtocol
}

class SGFunctionToken {
	internal let name: Symbol

	init(_ name: Symbol) {
		self.name = name
	}
}

class SGLines: SGTokenProtocol {
	internal let lines: [SGTokenProtocol]

	init(_ lines: [SGTokenProtocol]) {
		self.lines = lines
	}

	var description: String {
		fatalError("Not implemented")
	}
}

class SGScope: SGLines {

}

class SGCLines: SGLines {
	static func linesToString(_ lines: [SGTokenProtocol]) -> String {
		return lines.map {
			$0 is SGScope || $0 is SGFunctionDeclarationTokenProtocol
				? "\($0.description)\n"
				: "\($0.description);\n"
			}.joined()
	}

	override var description: String {
		return SGCLines.linesToString(lines)
	}
}

class SGSingleArgFunction: SGFunctionToken {

}

class SGDoubleArgFunction: SGFunctionToken {

}

class SGTripleArgFunction: SGFunctionToken {

}

typealias SGFunctionDefinition = (SGFunctionDeclarationTokenProtocol, SGScope)
