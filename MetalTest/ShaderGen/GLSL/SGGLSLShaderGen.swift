import Foundation

class SGGLSLShaderGen {
	typealias SingleArgFunction = SGCSingleArgFunction
	typealias DoubleArgFunction = SGCDoubleArgFunction
	typealias TripleArgFunction = SGCTripleArgFunction
	typealias Expression = SGCExpression
	typealias ReturnExpression = SGCReturnExpression
	typealias ParenthesesExpression = SGCParenthesesExpression

	private func precision(_ precision: Precision) -> String {
		switch precision {
		case .low:
			return "lowp"
		case .medium:
			return "mediump"
		case .high:
			return "highp"
		}
	}

	private func type(_ type: Type) -> String {
		switch type {
		case .int:
			return "int"
		case .real:
			return "float"
		case .vec2:
			return "vec2"
		case .vec3:
			return "vec3"
		case .vec4:
			return "vec4"
		}
	}

	func create(variable: Symbol, with decl: SGVariableDeclaration) -> String {
		let (p, t, _) = decl
		return "\(precision(p)) \(type(t)) \(variable)"
	}

	func create(varying: SGVariablesDeclaration) -> String {
		var result = ""
		for (symbol, decl) in varying {
			result.append("\t\tvarying \(create(variable: symbol, with: decl));\n")
		}
		return result
	}

	func create(int: IntT) -> String {
		return "\(int)"
	}

	func create(real: RealT) -> String {
		return "\(real)"
	}

	func create(vec2: Vec2RT) -> String {
		return "vec2(\(vec2.0), \(vec2.1))"
	}

	func create(vec3: Vec3RT) -> String {
		return "vec3(\(vec3.0), \(vec3.1), \(vec3.2))"
	}

	func create(vec4: Vec4RT) -> String {
		return "vec4(\(vec4.0), \(vec4.1), \(vec4.2), \(vec4.3))"
	}

	func create(value: Any, of type: Type) throws -> String {
		switch type {
			case .int:
				return create(int: value as! IntT)
			case .real:
				return create(real: value as! RealT)
			case .vec2:
				return create(vec2: value as! Vec2RT)
			case .vec3:
				return create(vec3: value as! Vec3RT)
			case .vec4:
				return create(vec4: value as! Vec4RT)
		}
	}

	func create(consts: SGConstsDeclaration) throws -> String {
		var result = ""
		for (symbol, (p, t, v)) in consts {
			result.append("\t\tconst \(precision(p)) \(type(t)) \(symbol) = \(try create(value: v, of: t));\n")
		}
		return result
	}
}
