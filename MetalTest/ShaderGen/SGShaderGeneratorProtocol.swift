import Foundation

protocol SGShaderGeneratorProtocol: SGShaderSyntaxProtocol, SGShaderIntrinsicsProtocol {
	func generate(shader: SGShader) throws -> SGShaderCode
}
