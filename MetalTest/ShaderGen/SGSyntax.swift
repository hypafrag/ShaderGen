import Foundation

protocol SGExpressionTokenProtocol: SGTokenProtocol {
}

protocol SGAriphmeticExpressionTokenProtocol: SGExpressionTokenProtocol {
	func add(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func subtract(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func negative() -> SGAriphmeticExpressionTokenProtocol
	func multiply(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func divide(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func assign(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
}

func +(lhs: SGAriphmeticExpressionTokenProtocol, rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return lhs.add(rhs: rhs)
}

func -(lhs: SGAriphmeticExpressionTokenProtocol, rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return lhs.subtract(rhs: rhs)
}

prefix func -(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return rhs.negative()
}

func *(lhs: SGAriphmeticExpressionTokenProtocol, rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return lhs.multiply(rhs: rhs)
}

func /(lhs: SGAriphmeticExpressionTokenProtocol, rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return lhs.divide(rhs: rhs)
}

infix operator <-: AssignmentPrecedence
func <-(lhs: SGAriphmeticExpressionTokenProtocol, rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return lhs.assign(rhs: rhs)
}

protocol SGVector2ExpressionTokenProtocol: SGAriphmeticExpressionTokenProtocol {
	var x: SGAriphmeticExpressionTokenProtocol { get }
	var y: SGAriphmeticExpressionTokenProtocol { get }
	var xy: SGVector2ExpressionTokenProtocol { get }
	var yx: SGVector2ExpressionTokenProtocol { get }
}

protocol SGVector3ExpressionTokenProtocol: SGVector2ExpressionTokenProtocol {
	var z: SGAriphmeticExpressionTokenProtocol { get }
}

protocol SGVector4ExpressionTokenProtocol: SGVector3ExpressionTokenProtocol {
	var w: SGAriphmeticExpressionTokenProtocol { get }
}

protocol SGVectorExpressionTokenProtocol: SGVector4ExpressionTokenProtocol {

}

class SGScopeId {
	let parent: SGScopeId?

	init(parent: SGScopeId? = nil) {
		self.parent = parent
	}
}

protocol SGTokenProtocol: CustomStringConvertible {
	func string(for scope: SGScopeId?) -> String
}

class SGDeclaraionToken: SGTokenProtocol {
	private let decl: String

	init(_ decl: String) {
		self.decl = decl
	}

	var description: String {
		return string(for: nil)
	}

	func string(for scope: SGScopeId?) -> String {
		return decl
	}
}

protocol SGFunctionDeclarationTokenProtocol: SGTokenProtocol {

}

protocol SGReturnExpressionTokenProtocol: SGTokenProtocol {

}

protocol SGFunctionProtocol {
	func call(_ args: SGExpressionTokenProtocol...) -> SGAriphmeticExpressionTokenProtocol
}

class SGFunctionToken {
	internal let name: SGSymbol

	init(_ name: SGSymbol) {
		self.name = name
	}
}

protocol SGLinesProtocol: SGTokenProtocol {

}

protocol SGScopeProtocol: SGLinesProtocol {

}

class SGSingleArgFunction: SGFunctionToken {

}

class SGDoubleArgFunction: SGFunctionToken {

}

class SGTripleArgFunction: SGFunctionToken {

}

typealias SGFunctionDefinition = (SGFunctionDeclarationTokenProtocol, SGScopeProtocol)
