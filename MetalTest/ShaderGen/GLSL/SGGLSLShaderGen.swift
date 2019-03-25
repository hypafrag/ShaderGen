import Foundation

class SGGLSLShaderGen: SGShaderGeneratorProtocol {
	typealias SingleArgFunction = SGCSingleArgFunction
	typealias DoubleArgFunction = SGCDoubleArgFunction
	typealias TripleArgFunction = SGCTripleArgFunction
	typealias Expression = SGCExpressionToken
	typealias VectorExpression = SGCVectorExpressionToken
	typealias ReturnExpression = SGCReturnExpressionToken
	typealias ParenthesesExpression = SGCParenthesesExpression
	typealias Lines = SGCLines
	typealias Scope = SGCScope

	internal static func precision(_ precision: Precision) -> String {
		switch precision {
		case .low:
			return "lowp"
		case .medium:
			return "mediump"
		case .high:
			return "highp"
		}
	}

	internal static func type(_ type: Type) -> String {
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

	internal func create(variable: Symbol, with decl: SGVariableDeclaration) -> String {
		let (p, t, _) = decl
		return "\(SGGLSLShaderGen.precision(p)) \(SGGLSLShaderGen.type(t)) \(variable)"
	}

	internal func create(varying: SGVariablesDeclaration) -> String {
		var result = ""
		for (symbol, decl) in varying {
			result.append("varying \(create(variable: symbol, with: decl));\n")
		}
		return result
	}

	internal func create(uniforms: SGVariablesDeclaration) -> String {
		var result = ""
		for (symbol, decl) in uniforms {
			result.append("uniform \(create(variable: symbol, with: decl));\n")
		}
		return result
	}

	internal func create(int: IntT) -> String {
		return "\(int)"
	}

	internal func create(real: RealT) -> String {
		return "\(real)"
	}

	internal func create(vec2: Vec2RT) -> String {
		return "vec2(\(vec2.0), \(vec2.1))"
	}

	internal func create(vec3: Vec3RT) -> String {
		return "vec3(\(vec3.0), \(vec3.1), \(vec3.2))"
	}

	internal func create(vec4: Vec4RT) -> String {
		return "vec4(\(vec4.0), \(vec4.1), \(vec4.2), \(vec4.3))"
	}

	internal func create(value: Any, of type: Type) throws -> String {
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

	internal func create(consts: SGConstsDefinition) throws -> String {
		var result = ""
		for (symbol, (p, t, v)) in consts {
			result.append("const \(SGGLSLShaderGen.precision(p)) \(SGGLSLShaderGen.type(t)) \(symbol) = \(try create(value: v, of: t));\n")
		}
		return result
	}

	func generate(shader: SGShader) throws -> String {
		var vsCode = ""

		let uniforms = shader.uniforms()
		if !uniforms.isEmpty {
			vsCode.append(contentsOf: create(uniforms: uniforms))
			vsCode.append("\n")
		}

		let vsIn = shader.vertexShaderIn()
		if !vsIn.isEmpty {
			vsCode.append(contentsOf: create(varying: vsIn))
			vsCode.append("\n")
		}

		let globConsts = shader.globalConsts()
		if !globConsts.isEmpty {
			vsCode.append(contentsOf: try create(consts: globConsts))
			vsCode.append("\n")
		}

		let funcs = shader.functions()
		if !funcs.isEmpty {
			let functions = L(funcs.map{ (decl, body) -> [SGTokenProtocol] in
				return [decl, body]
			}.reduce([], +))
			vsCode.append(functions.description)
		}

		let vsFunction = L([
			SGGLSLVoidFunctionDeclarationToken("main", []),
			shader.vertexFunction()
		])
		vsCode.append(vsFunction.description)

		return vsCode
	}
}
