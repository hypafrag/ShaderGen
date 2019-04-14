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

	internal static func precision(_ precision: SGPrecision) -> String {
		switch precision {
		case .low:
			return "lowp"
		case .medium:
			return "mediump"
		case .high:
			return "highp"
		}
	}

	internal static func type(_ type: SGType) -> String {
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

	internal func define(variable: SGSymbol, with decl: SGVariableDeclaration) throws -> String {
		let (p, t, v) = decl
		if let v = v {
			return "\(SGGLSLShaderGen.precision(p)) \(SGGLSLShaderGen.type(t)) \(variable) = \(try define(value: v, of: t))"
		} else {
			return "\(SGGLSLShaderGen.precision(p)) \(SGGLSLShaderGen.type(t)) \(variable)"
		}
	}

	internal func define(attributes: SGVaryingsDeclaration) throws -> String {
		var result = ""
		for (symbol, decl) in attributes {
			result.append("attribute \(try define(variable: symbol, with: (decl.0, decl.1, nil)));\n")
		}
		return result
	}

	internal func define(samplers: SGSamplersDeclaration) -> String {
		var result = ""
		for (symbol, _) in samplers {
			result.append("uniform sampler2D \(symbol);\n")
		}
		return result
	}

	internal func define(varying: SGVaryingsDeclaration) throws -> String {
		var result = ""
		for (symbol, decl) in varying {
			result.append("varying \(try define(variable: symbol, with: (decl.0, decl.1, nil)));\n")
		}
		return result
	}

	internal func define(uniforms: SGVariablesDeclaration) throws -> String {
		var result = ""
		for (symbol, decl) in uniforms {
			result.append("uniform \(try define(variable: symbol, with: decl));\n")
		}
		return result
	}

	internal func define(value: Any, of type: SGType) throws -> String {
		switch type {
			case .int:
				return C(value as! Int).string(for: nil)
			case .real:
				return C(value as! SGReal).string(for: nil)
			case .vec2:
				let vec2 = value as! SGVec2
				return "vec2(\(vec2.0), \(vec2.1))"
			case .vec3:
				let vec3 = value as! SGVec3
				return "vec3(\(vec3.0), \(vec3.1), \(vec3.2))"
			case .vec4:
				let vec4 = value as! SGVec4
				return "vec4(\(vec4.0), \(vec4.1), \(vec4.2), \(vec4.3))"
		}
	}

	internal func define(consts: SGConstsDefinition) throws -> String {
		var result = ""
		for (symbol, (p, t, v)) in consts {
			result.append("const \(SGGLSLShaderGen.precision(p)) \(SGGLSLShaderGen.type(t)) \(symbol) = \(try define(value: v, of: t));\n")
		}
		return result
	}

	func generate(shader: SGShader, uniforms: SGVariablesDeclaration, attributes: SGVaryingsDeclaration?, samplers: SGSamplersDeclaration?, varyings: SGVaryingsDeclaration, main: SGScopeProtocol) throws -> String {
		var code = "#version 100\n"

		if !uniforms.isEmpty {
			code.append(contentsOf: try define(uniforms: uniforms))
			code.append("\n")
		}

		if let attributes = attributes, !attributes.isEmpty {
			code.append(contentsOf: try define(attributes: attributes))
			code.append("\n")
		}

		if !varyings.isEmpty {
			code.append(contentsOf: try define(varying: varyings))
			code.append("\n")
		}

		if let samplers = samplers, !samplers.isEmpty {
			code.append(contentsOf: define(samplers: samplers))
			code.append("\n")
		}

		let globConsts = shader.globalConsts()
		if !globConsts.isEmpty {
			code.append(contentsOf: try define(consts: globConsts))
			code.append("\n")
		}

		let funcs = shader.functions()
		if !funcs.isEmpty {
			let functions = L(funcs.map{ (decl, body) -> [SGTokenProtocol] in
				return [decl, body]
			}.reduce([], +))
			code.append(functions.string(for: nil))
		}

		let mainDefinition = L([
			SGGLSLVoidFunctionDeclarationToken("main", []),
			main
		])
		code.append(mainDefinition.string(for: nil))

		return code
	}

	func generate(shader: SGShader) throws -> SGShaderCode {
		return SGGLSLShaderCode(
			vsCode: try generate(
				shader: shader,
				uniforms: shader.vertexUniforms(),
				attributes: shader.vertexIn(),
				samplers: nil,
				varyings: shader.fragmentIn(),
				main: shader.vertexFunction()
			),
			fsCode: try generate(
				shader: shader,
				uniforms: shader.fragmentUniforms(),
				attributes: nil,
				samplers: shader.fragmentSamplers(),
				varyings: shader.fragmentIn(),
				main: shader.fragmentFunction()
			)
		)
	}
}
