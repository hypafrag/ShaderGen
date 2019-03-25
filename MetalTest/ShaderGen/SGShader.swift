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

	func vertexShaderIn() -> SGVariablesDeclaration {
		return [:]
	}

	func uniforms() -> SGVariablesDeclaration {
		return [:]
	}

	func vertexFunction() -> SGScopeProtocol {
		return SGCScope([])
	}

	func generate() throws -> String {
		return try generator.generate(shader: self)
	}
}
