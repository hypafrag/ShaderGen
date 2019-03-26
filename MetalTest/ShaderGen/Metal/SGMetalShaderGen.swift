import Foundation

class SGMetalShaderGen: SGShaderGeneratorProtocol {
	typealias SingleArgFunction = SGCSingleArgFunction
	typealias DoubleArgFunction = SGCDoubleArgFunction
	typealias TripleArgFunction = SGCTripleArgFunction
	typealias Expression = SGCExpressionToken
	typealias VectorExpression = SGCVectorExpressionToken
	typealias ReturnExpression = SGCReturnExpressionToken
	typealias ParenthesesExpression = SGCParenthesesExpression
	typealias Lines = SGCLines
	typealias Scope = SGCScope

	func metalReal(for precision: SGPrecision) -> SGSymbol {
		switch precision {
		case .low:
			return "half"
		case .medium:
			return "float"
		case .high:
			return "double"
		}
	}

	func metalSuffix(for type: SGType) -> String {
		switch type {
		case .int:
			return ""
		case .real:
			return ""
		case .vec2:
			return "2"
		case .vec3:
			return "3"
		case .vec4:
			return "4"
		}
	}

	func metalType(_ type: SGType, with precision: SGPrecision) -> String {
		return "\(metalReal(for: precision))\(metalSuffix(for: type))"
	}

	func metalSemanics(_ semantics: SGVaryingSemantics) -> String {
		switch semantics {
		case .position:
			return "position"
		}
	}

//	func createMTL(vsVarying: SGVariablesDeclaration) -> String {
//		var result = "\tstruct VertexVSIn {\n"
//		for (symbol, (precision, type, _)) in vsVarying {
//			result.append("\t\t\(metalType(type, with: precision)) \(symbol);\n")
//		}
//		result.append("\t};\n")
//		return result
//	}

	internal func define(variable: SGSymbol, with decl: SGVariableDeclaration) -> String {
		let (p, t, _) = decl
		return "\(metalType(t, with: p)) \(variable)"
	}

//	internal func define(varying: SGVariablesDeclaration) -> String {
//		var result = ""
//		for (symbol, decl) in varying {
//			result.append("varying \(define(variable: symbol, with: decl));\n")
//		}
//		return result
//	}

//	internal func define(uniforms: SGVariablesDeclaration) -> String {
//		var result = ""
//		for (symbol, decl) in uniforms {
//			result.append("uniform \(define(variable: symbol, with: decl));\n")
//		}
//		return result
//	}

//	internal func define(value: Any, of type: SGType) throws -> String {
//		switch type {
//		case .int:
//			return C(value as! Int).description
//		case .real:
//			return C(value as! Float).description
//		case .vec2:
//			let vec2 = value as! SGVec2
//			return "vec2(\(vec2.0), \(vec2.1))"
//		case .vec3:
//			let vec3 = value as! SGVec3
//			return "vec3(\(vec3.0), \(vec3.1), \(vec3.2))"
//		case .vec4:
//			let vec4 = value as! SGVec4
//			return "vec4(\(vec4.0), \(vec4.1), \(vec4.2), \(vec4.3))"
//		}
//	}

//	internal func define(consts: SGConstsDefinition) throws -> String {
//		var result = ""
//		for (symbol, (p, t, v)) in consts {
//			result.append("const \(SGGLSLShaderGen.precision(p)) \(SGGLSLShaderGen.type(t)) \(symbol) = \(try define(value: v, of: t));\n")
//		}
//		return result
//	}

	func generate(shader: SGShader) throws -> SGShaderCode {
		var code: String = ""

		code.append("#include <metal_stdlib>\n")
		code.append("using namespace metal;\n")

		let vsUniforms = shader.vertexUniforms()
		if !vsUniforms.isEmpty {
			code.append("\nstruct VertexUniforms {\n")
			for (symbol, decl) in vsUniforms {
				code.append("\(define(variable: symbol, with: decl));\n")
			}
			code.append("};\n")
		}

		let fsUniforms = shader.fragmentUniforms()
		if !fsUniforms.isEmpty {
			code.append("\nstruct FragmentUniforms {\n")
			for (symbol, decl) in fsUniforms {
				code.append("\(define(variable: symbol, with: decl));\n")
			}
			code.append("};\n")
		}

		let vsIn = shader.vertexIn()
		if !vsIn.isEmpty {
			code.append("\nstruct VertexIn {\n")
			var i = 0;
			for (symbol, decl) in vsIn {
				let (p, t, _) = decl
				code.append("\(define(variable: symbol, with: (p, t, nil))) [[attribute(\(i))]];\n")
				i += 1
			}
			code.append("};\n")
		}

		let fsIn = shader.fragmentIn()
		if !fsIn.isEmpty {
			code.append("\nstruct FragmentIn {\n")
			var i = 0;
			for (symbol, decl) in fsIn {
				let (p, t, s) = decl
				code.append("\(define(variable: symbol, with: (p, t, nil)))")
				if let s = s {
					code.append("[[\(metalSemanics(s))]]")
				}
				code.append(";\n")
				i += 1
			}
			code.append("};\n")
		}

		code.append("\nvertex VertexVSOut vs(const VertexVSIn vertexIn [[stage_in]],\n")
		code.append("\tconstant VertexUniforms &uniforms [[buffer(1)]]) {\n")
		code.append("VertexVSOut vertexOut;\n")

		code.append(shader.vertexFunction().description)

		code.append("\nreturn vertexOut;\n")
		code.append("}\n")


		code.append("\nfragment half4 fs(const VertexVSOut fragIn [[stage_in]],\n")
		code.append("\tconstant FragmentUniforms &uniforms [[buffer(1)]]) {\n")
		code.append("half4 fragColor;\n")

		code.append(shader.fragmentFunction().description)

		code.append("\nreturn fragColor;\n")
		code.append("}\n")

		return SGMetalShaderCode(code: code)
	}
}
