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

	internal func define(variable: SGSymbol, with decl: SGVariableDeclaration) -> String {
		let (p, t, _) = decl
		return "\(metalType(t, with: p)) \(variable)"
	}

	func generate(shader: SGShader) throws -> SGShaderCode {
		var code: String = ""

		code.append("#include <metal_stdlib>\n")
		code.append("using namespace metal;\n")

		let vsUniforms = shader.vertexUniforms()
		if !vsUniforms.isEmpty {
			code.append("\nstruct VertexUniforms {\n")
			for (symbol, decl) in vsUniforms {
				code.append("\t\(define(variable: symbol, with: decl));\n")
			}
			code.append("};\n")
		}

		let fsUniforms = shader.fragmentUniforms()
		if !fsUniforms.isEmpty {
			code.append("\nstruct FragmentUniforms {\n")
			for (symbol, decl) in fsUniforms {
				code.append("\t\(define(variable: symbol, with: decl));\n")
			}
			code.append("};\n")
		}

		let vsIn = shader.vertexIn()
		if !vsIn.isEmpty {
			code.append("\nstruct VertexIn {\n")
			var i = 0;
			for (symbol, decl) in vsIn {
				let (p, t, _) = decl
				code.append("\t\(define(variable: symbol, with: (p, t, nil))) [[attribute(\(i))]];\n")
				i += 1
			}
			code.append("};\n")
		}

		var fsIn = shader.fragmentIn()
		fsIn["position"] = (.medium, .vec4, .position)
		if !fsIn.isEmpty {
			code.append("\nstruct FragmentIn {\n")
			var i = 0
			for (symbol, decl) in fsIn {
				let (p, t, s) = decl
				code.append("\t\(define(variable: symbol, with: (p, t, nil)))")
				if let s = s {
					code.append("[[\(metalSemanics(s))]]")
				}
				code.append(";\n")
				i += 1
			}
			code.append("};\n")
		}

		code.append("\nvertex FragmentIn vs(const VertexIn vertexIn [[stage_in]]")
		if !vsUniforms.isEmpty {
			code.append("\n\t, constant VertexUniforms &uniforms [[buffer(1)]]")
		}
		code.append(") {\n")
		code.append("FragmentIn fragmentIn;\n")

		code.append(shader.vertexFunction().string(for: SGMetalVertexScope()))

		code.append("\nreturn fragmentIn;\n")
		code.append("}\n")

		code.append("\nfragment float4 fs(const FragmentIn fragmentIn [[stage_in]]")
		var i = 0
		for (symbol, _) in shader.fragmentSamplers() {
			code.append("\n\t, sampler \(symbol) [[sampler(\(i))]]")
			code.append("\n\t, texture2d<float> \(symbol)Tex [[texture(\(i))]]")
			i += 1
		}
		if !fsUniforms.isEmpty {
			code.append("\n\t, constant FragmentUniforms &uniforms [[buffer(1)]]")
		}
		code.append(") {\n")

		code.append("float4 fragColor;\n")

		code.append(shader.fragmentFunction().string(for: SGMetalFragmentScope()))

		code.append("\nreturn fragColor;\n")
		code.append("}\n")

		return SGMetalShaderCode(code: code)
	}
}
