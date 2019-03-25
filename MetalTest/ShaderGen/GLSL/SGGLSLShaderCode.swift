import Foundation

class SGGLSLShaderCode : SGShaderCode {
	public let vsCode: String
	public let fsCode: String

	init(vsCode: String, fsCode: String) {
		self.vsCode = vsCode
		self.fsCode = fsCode
	}
}
