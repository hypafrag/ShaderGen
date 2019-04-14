import Foundation

class SGGLSLFunctionDeclarationToken: SGFunctionDeclarationTokenProtocol {
	private let token: String

	init(_ name: String, _ decl: SGFuncDeclaration) {
		let returnType = "\(SGGLSLShaderGen.precision(decl.0)) \(SGGLSLShaderGen.type(decl.1))"
		let args = decl.2.map { (p, t, name) -> String in
			return "\(SGGLSLShaderGen.precision(p)) \(SGGLSLShaderGen.type(t)) \(name)"
		}.joined(separator: ", ")

		token = "\(returnType) \(name)(\(args))"
	}

	var description: String {
		return string(for: nil)
	}

	func string(for scope: SGScopeId?) -> String {
		return token
	}
}

class SGGLSLVoidFunctionDeclarationToken: SGFunctionDeclarationTokenProtocol {
	private let token: String

	init(_ name: String, _ args: SGFuncArgsDeclaration) {
		let argsString = args.map { (p, t, name) -> String in
			return "\(SGGLSLShaderGen.precision(p)) \(SGGLSLShaderGen.type(t)) \(name)"
			}.joined(separator: ", ")

		token = "void \(name)(\(argsString))"
	}

	var description: String {
		return string(for: nil)
	}

	func string(for scope: SGScopeId?) -> String {
		return token
	}
}

class SGGLSLControlStructureToken: SGControlStructureTokenProtocol {
	private let token: String

	init(_ token: String) {
		self.token = token
	}

	var description: String {
		return string(for: nil)
	}

	func string(for scope: SGScopeId?) -> String {
		return token
	}
}
