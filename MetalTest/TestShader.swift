import Foundation

//fileprivate let vsCode = """
//#version 330
//
//in vec3 pos;
//
//void main()
//{
//gl_Position = vec4(pos, 1.0);
//}
//
//"""
//
//fileprivate let fsCode = """
//#version 330
//
//out vec4 fragColor;
//
//void main()
//{
//fragColor = vec4(0.0, 1.0, 0.0, 1.0);
//}
//
//"""

//fileprivate let vsCode = """
//#version 100
//
//attribute vec3 attrPos;
//attribute vec2 attrUV;
//
//varying mediump vec2 uv;
//
//void main()
//{
//	gl_Position = vec4(attrPos, 1.0);
//	uv = attrUV;
//}
//
//"""
//
//fileprivate let fsCode = """
//#version 100
//
//varying mediump vec2 uv;
//
//uniform sampler2D textureSampler;
//
//void main()
//{
//	gl_FragColor = vec4(texture2D(textureSampler, uv).rgb, 1.0); //vec4(uv.x, 1.0, uv.y, 1.0);
//}
//
//"""

class TestShader: SGShader {
	lazy var attrPos = VV("attrPos", .VertexAttribute)
	lazy var attrUV = VV("attrUV", .VertexAttribute)
	override func vertexIn() -> SGVaryingsDeclaration {
		return [
			"attrPos": (.medium, .vec3, nil),
			"attrUV": (.medium, .vec2, nil),
		]
	}

	lazy var uv = VV("uv", .FragmentAttribute)
	override func fragmentIn() -> SGVaryingsDeclaration {
		return [
			"uv": (.medium, .vec2, nil)
		]
	}

	override func vertexFunction() -> SGScopeProtocol {
		return S([
			SGPosition <- CV4(.medium, xyz: attrPos, w: C(1.0)),
			uv <- attrUV
		])
	}

	lazy var textureSampler = SAM("textureSampler")
	override func fragmentSamplers() -> SGSamplersDeclaration {
		return [
			"textureSampler": ()
		]
	}

	override func fragmentFunction() -> SGScopeProtocol {
		return S([
			SGFragColor <- sample2D(textureSampler, uv)
		])
	}
}
