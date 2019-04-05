import Foundation

class SGShader {
	let generator: SGShaderGeneratorProtocol

	init(generator: SGShaderGeneratorProtocol) {
		self.generator = generator
	}

	func globalConsts() -> SGConstsDefinition {
		return [:]
	}

	func functions() -> [SGFunctionDefinition] {
		return []
	}

	func vertexIn() -> SGVaryingsDeclaration {
		return [:]
	}

	func vertexUniforms() -> SGVariablesDeclaration {
		return [:]
	}

	func vertexFunction() -> SGScopeProtocol {
		return SGCScope([])
	}

	func fragmentIn() -> SGVaryingsDeclaration {
		return [:]
	}

	func fragmentUniforms() -> SGVariablesDeclaration {
		return [:]
	}

	func fragmentSamplers() -> SGSamplersDeclaration {
		return [:]
	}

	func fragmentFunction() -> SGScopeProtocol {
		return SGCScope([])
	}

	func generate() throws -> SGShaderCode {
		return try generator.generate(shader: self)
	}
}
