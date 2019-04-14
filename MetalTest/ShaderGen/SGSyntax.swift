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

	func less(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func more(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func equal(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func lessOrEqual(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
	func moreOrEqual(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol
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

func <(lhs: SGAriphmeticExpressionTokenProtocol, rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return lhs.less(rhs: rhs)
}

func >(lhs: SGAriphmeticExpressionTokenProtocol, rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return lhs.more(rhs: rhs)
}

func ==(lhs: SGAriphmeticExpressionTokenProtocol, rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return lhs.equal(rhs: rhs)
}

func <=(lhs: SGAriphmeticExpressionTokenProtocol, rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return lhs.lessOrEqual(rhs: rhs)
}

func >=(lhs: SGAriphmeticExpressionTokenProtocol, rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
	return lhs.moreOrEqual(rhs: rhs)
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

protocol SGControlStructureTokenProtocol: SGTokenProtocol {

}

protocol SGFunctionDeclarationTokenProtocol: SGTokenProtocol {

}

protocol SGReturnExpressionTokenProtocol: SGTokenProtocol {

}

protocol SGFunctionProtocol: SGTokenProtocol {
	func call(_ args: SGExpressionTokenProtocol...) -> SGAriphmeticExpressionTokenProtocol
}

protocol SGLinesProtocol: SGTokenProtocol {

}

protocol SGScopeProtocol: SGLinesProtocol {

}

protocol SGSingleArgFunctionProtocol: SGFunctionProtocol {

}

protocol SGDoubleArgFunctionProtocol: SGFunctionProtocol {

}

protocol SGTripleArgFunctionProtocol: SGFunctionProtocol {

}

typealias SGFunctionDefinition = (SGFunctionDeclarationTokenProtocol, SGScopeProtocol)
