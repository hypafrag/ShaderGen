import Foundation
import simd

extension SGMetalShaderGen: SGShaderSyntaxProtocol {
	func V(_ name: SGSymbol) -> SGExpressionTokenProtocol {
		return Expression(name)
	}

	func VV(_ name: SGSymbol) -> SGVectorExpressionTokenProtocol {
		return VectorExpression(name)
	}

	func E(_ expr: String) -> SGExpressionTokenProtocol {
		return Expression(expr)
	}

	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ value: Any) -> SGDeclaraionToken {
		return SGDeclaraionToken(define(variable: name, with: (p, t, value)))
	}

	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol) -> SGDeclaraionToken {
		return SGDeclaraionToken(define(variable: name, with: (p, t, nil)))
	}

	func F(_ name: SGSymbol) -> SGFunctionToken {
		return SGFunctionToken(name)
	}

	func FUNC(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ args: [(SGPrecision, SGType, SGSymbol)]) -> SGFunctionDeclarationTokenProtocol {
		return SGGLSLFunctionDeclarationToken(name, (p, t, args))
	}

	func C(_ float: Float) -> SGExpressionTokenProtocol {
		return Expression("\(float)")
	}

	func C(_ int: Int) -> SGExpressionTokenProtocol {
		return Expression("\(int)")
	}

	func C(_ str: String) -> SGExpressionTokenProtocol {
		return Expression("\"\(str)\"")
	}

	func CV2(_ p: SGPrecision, _ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return Expression("\(metalType(.vec2, with: p))(\(x), \(y))")
	}

	func CV3(_ p: SGPrecision, _ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol, _ z: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return Expression("\(metalType(.vec3, with: p))(\(x), \(y), \(z))")
	}

	func CV4(_ p: SGPrecision, xyz: SGExpressionTokenProtocol, w: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return Expression("\(metalType(.vec4, with: p))(\(xyz), \(w))")
	}

	func CV4(_ p: SGPrecision, _ x: SGExpressionTokenProtocol, _ y: SGExpressionTokenProtocol, _ z: SGExpressionTokenProtocol, _ w: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return Expression("\(metalType(.vec4, with: p))(\(x), \(y), \(z), \(w))")
	}

	func P(_ expr: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		return ParenthesesExpression(expr as! Expression)
	}

	func L(_ lines: [SGTokenProtocol]) -> SGLinesProtocol {
		return Lines(lines)
	}

	func S(_ lines: [SGTokenProtocol]) -> SGScopeProtocol {
		return Scope(lines)
	}

	func RETURN(_ expr: SGExpressionTokenProtocol) -> SGReturnExpressionTokenProtocol {
		return ReturnExpression(expr as! Expression)
	}

	var SGPosition: SGVectorExpressionTokenProtocol {
		return VectorExpression("vertexOut.position")
	}

	var SGFragPosition: SGVectorExpressionTokenProtocol {
		return VectorExpression("fragIn.vertexOut.position")
	}

	var SGFragColor: SGVectorExpressionTokenProtocol {
		return VectorExpression("fragColor")
	}
}
