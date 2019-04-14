import Foundation
import simd

extension SGMetalShaderGen: SGShaderSyntaxProtocol {
	var shaderSymbols: [SGSymbol: SGShaderValueType] {
		return [:]
	}

	func V(_ name: SGSymbol) -> SGAriphmeticExpressionTokenProtocol {
		return Expression(name)
	}

	func V(_ name: SGSymbol, _ type: SGShaderValueType) -> SGAriphmeticExpressionTokenProtocol {
		switch type {
		case .VertexAttribute:
			return Expression("vertexIn.\(name)")
		case .FragmentAttribute:
			return Expression("fragmentIn.\(name)")
		case .Sampler:
			fallthrough
		case .Variable:
			return Expression(name)
		}
	}

	func VV(_ name: SGSymbol) -> SGVectorExpressionTokenProtocol {
		return VectorExpression(name)
	}

	func VV(_ name: SGSymbol, _ type: SGShaderValueType) -> SGVectorExpressionTokenProtocol {
		switch type {
		case .VertexAttribute:
			return VectorExpression("vertexIn.\(name)")
		case .FragmentAttribute:
			return VectorExpression("fragmentIn.\(name)")
		case .Sampler:
			fallthrough
		case .Variable:
			return VectorExpression(name)
		}
	}

	func VV(_ name: SGSymbol, _ type: SGShaderValueType) -> SGAriphmeticExpressionTokenProtocol {
		switch type {
		case .VertexAttribute:
			return Expression("vertexIn.\(name)")
		case .FragmentAttribute:
			return Expression("fragmentIn.\(name)")
		case .Sampler:
			fallthrough
		case .Variable:
			return Expression(name)
		}
	}

	func E(_ expr: String) -> SGAriphmeticExpressionTokenProtocol {
		return Expression(expr)
	}

	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ value: Any) -> SGDeclaraionToken {
		return SGDeclaraionToken(define(variable: name, with: (p, t, value)))
	}

	func VAR(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol) -> SGDeclaraionToken {
		return SGDeclaraionToken(define(variable: name, with: (p, t, nil)))
	}

	func SAM(_ name: SGSymbol) -> SGExpressionTokenProtocol {
		return name
	}

	func F(_ name: SGSymbol) -> SGFunctionProtocol {
		return SGCFunctionToken(name)
	}

	func FUNC(_ p: SGPrecision, _ t: SGType, _ name: SGSymbol, _ args: [(SGPrecision, SGType, SGSymbol)]) -> SGFunctionDeclarationTokenProtocol {
		return SGGLSLFunctionDeclarationToken(name, (p, t, args))
	}

	func C(_ float: Float) -> SGAriphmeticExpressionTokenProtocol {
		return Expression("\(float)")
	}

	func C(_ double: Double) -> SGAriphmeticExpressionTokenProtocol {
		return Expression("\(double)")
	}

	func C(_ int: Int) -> SGAriphmeticExpressionTokenProtocol {
		return Expression("\(int)")
	}

	func C(_ str: String) -> SGAriphmeticExpressionTokenProtocol {
		return Expression("\"\(str)\"")
	}

	func CV2(_ p: SGPrecision, _ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return Expression("\(metalType(.vec2, with: p))(\(x), \(y))")
	}

	func CV3(_ p: SGPrecision, _ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol, _ z: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return Expression("\(metalType(.vec3, with: p))(\(x), \(y), \(z))")
	}

	func CV4(_ p: SGPrecision, xyz: SGAriphmeticExpressionTokenProtocol, w: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return Expression("\(metalType(.vec4, with: p))(\(xyz), \(w))")
	}

	func CV4(_ p: SGPrecision, _ x: SGAriphmeticExpressionTokenProtocol, _ y: SGAriphmeticExpressionTokenProtocol, _ z: SGAriphmeticExpressionTokenProtocol, _ w: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return Expression("\(metalType(.vec4, with: p))(\(x), \(y), \(z), \(w))")
	}

	func P(_ expr: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return ParenthesesExpression(expr as! Expression)
	}

	func L(_ lines: [SGTokenProtocol]) -> SGLinesProtocol {
		return Lines(lines)
	}

	func S(_ lines: [SGTokenProtocol]) -> SGScopeProtocol {
		return Scope(lines)
	}

	func RETURN(_ expr: SGAriphmeticExpressionTokenProtocol) -> SGReturnExpressionTokenProtocol {
		return ReturnExpression(expr as! Expression)
	}

	func IF(_ expr: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol) -> SGLinesProtocol {
		return SGCSyntax.IF(expr, scope)
	}

	func IF(_ expr: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol, ELSE elseScope: SGScopeProtocol) -> SGLinesProtocol {
		return SGCSyntax.IF(expr, scope, ELSE: elseScope)
	}

	func FOR(times: SGAriphmeticExpressionTokenProtocol, _ scope: SGScopeProtocol) -> SGLinesProtocol {
		return SGCSyntax.FOR(times: times, scope)
	}

	var SGPosition: SGVectorExpressionTokenProtocol {
		return VectorExpression("fragmentIn.position")
	}

	var SGFragPosition: SGVectorExpressionTokenProtocol {
		return VectorExpression("fragmentIn.position")
	}

	var SGFragColor: SGVectorExpressionTokenProtocol {
		return VectorExpression("fragColor")
	}
}
