import simd
import Metal
import MetalKit
import GLKit

typealias Vertex = (float3, float2)

private let Vertices: [Vertex] = [
	(
		float3(-0.5, -0.5, 0.0),
		float2(0.0, 8.0)
	), (
		float3(-0.5, 0.5, 0.0),
		float2(0.0, 0.0)
	), (
		float3(0.5, 0.5, 0.0),
		float2(8.0, 0.0)
	), (
		float3(0.5, -0.5, 0.0),
		float2(8.0, 8.0)
	)
]

private let Indices: [UInt16] = [
	0, 1, 2,
	2, 3, 0
]

private let TextureBitmap: [UInt8] = [
	0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0x00, 0x00, 0xFF,
	0x00, 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF
]

class Rectangle: RenderModel {

	private let vertexBuffer: MTLBuffer!
	private let indexBuffer: MTLBuffer!
	private let texture: MTLTexture!
	private let samplerState: MTLSamplerState!
	private let pipelineState: MTLRenderPipelineState!

	init(device: MTLDevice) throws {
//		let textureLoader = MTKTextureLoader(device: device)
//		let textureURL = Bundle.main.urlForImageResource("coon.png")!
//		texture = try textureLoader.newTexture(URL: textureURL, options: nil)

		let td = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: 2, height: 2, mipmapped: false)
		texture = device.makeTexture(descriptor: td)
		texture.replace(region: MTLRegionMake2D(0, 0, 2, 2), mipmapLevel: 0, withBytes: TextureBitmap, bytesPerRow: MemoryLayout<UInt8>.stride * 4 * 2)

		vertexBuffer = device.makeBuffer(bytes: Vertices, length: Vertices.count * MemoryLayout<Vertex>.stride, options: [])
		indexBuffer = device.makeBuffer(bytes: Indices, length: Indices.count * MemoryLayout<UInt16>.stride, options: [])

		let vd = MTLVertexDescriptor()
		vd.attributes[0].format = .float3
		vd.attributes[0].offset = 0
		vd.attributes[0].bufferIndex = 0
		vd.attributes[1].format = .float2
		vd.attributes[1].offset = MemoryLayout<float3>.size
		vd.attributes[1].bufferIndex = 0
		vd.layouts[0].stride = MemoryLayout<Vertex>.stride

		let sd = MTLSamplerDescriptor()
		sd.minFilter = .nearest
		sd.magFilter = .nearest
		sd.sAddressMode = .repeat
		sd.tAddressMode = .repeat
		sd.rAddressMode = .repeat
		samplerState = device.makeSamplerState(descriptor: sd)

		let generator = SGMetalShaderGen()
		let shader = TestShader(generator: generator)
		let shaderCode = try! shader.generate() as! SGMetalShaderCode

		let library = try! device.makeLibrary(source: shaderCode.code, options: nil)
//		let library = device.makeDefaultLibrary()!

		let pld = MTLRenderPipelineDescriptor()
		pld.vertexFunction = library.makeFunction(name: "vs")
		pld.fragmentFunction = library.makeFunction(name: "fs")
		pld.colorAttachments[0].pixelFormat = .bgra8Unorm
		pld.vertexDescriptor = vd

		pipelineState = try device.makeRenderPipelineState(descriptor: pld)
	}

	func encode(encoder: MTLRenderCommandEncoder) {
		encoder.setRenderPipelineState(pipelineState)
		encoder.setVertexBuffer(vertexBuffer, offset: 0, index: 0)
		encoder.setFragmentSamplerState(samplerState, index: 0)
		encoder.setFragmentTexture(texture, index: 0)
		encoder.drawIndexedPrimitives(type: .triangle, indexCount: Indices.count, indexType: .uint16, indexBuffer: indexBuffer, indexBufferOffset: 0)
	}
}

class GLRectangle {
	private let context: NSOpenGLContext
	private var vertexBuffer = GLuint()
	private var vertexArray = GLuint()
	private var elementBuffer = GLuint()

	private var texture = GLuint()

	private var shaderProgram = GLuint()
	private var vertexShader = GLuint()
	private var fragmentShader = GLuint()

	func checkGLError() {
		let error = glGetError()
		assert(error == GLenum(GL_NO_ERROR))
	}

	func checkShaderErrors(shader: GLuint) {
		var message = [CChar](repeating: CChar(0), count: 256)
		var length = GLsizei(0)
		glGetShaderInfoLog(shader, 256, &length, &message)
		let s = String(utf8String: message)!
		if s.count > 0 {
			print("Shader compile log: \(s)")
			assertionFailure()
		}
	}

	func checkProgramErrors(program: GLuint) {
		var message = [CChar](repeating: CChar(0), count: 256)
		var length = GLsizei(0)
		glGetProgramInfoLog(program, 256, &length, &message)
		let s = String(utf8String: message)!
		if s.count > 0 {
			print("Program compile log: \(s)")
			assertionFailure()
		}
	}

	private func initShaders() {
		let SL_VERSION = String(cString: glGetString(GLenum(GL_SHADING_LANGUAGE_VERSION))!)
		NSLog("\(SL_VERSION)")

		let glsl = TestShader(generator: SGGLSLShaderGen())
		let glslCode = try! glsl.generate() as! SGGLSLShaderCode
		let vsCode = glslCode.vsCode
		let fsCode = glslCode.fsCode

		NSLog(vsCode)

		vertexShader = glCreateShader(GLenum(GL_VERTEX_SHADER))
		var vsCodeCStr = UnsafePointer<GLchar>(vsCode.cString(using: .utf8))
		glShaderSource(vertexShader, 1, &vsCodeCStr, nil)
		glCompileShader(vertexShader)

		checkShaderErrors(shader: vertexShader)
		checkGLError()

		NSLog(fsCode)

		fragmentShader = glCreateShader(GLenum(GL_FRAGMENT_SHADER))
		var fsCodeCStr = UnsafePointer<GLchar>(fsCode.cString(using: .utf8))
		glShaderSource(fragmentShader, 1, &fsCodeCStr, nil)
		glCompileShader(fragmentShader)

		checkShaderErrors(shader: fragmentShader)
		checkGLError()

		shaderProgram = glCreateProgram()

		glAttachShader(shaderProgram, vertexShader)
		glAttachShader(shaderProgram, fragmentShader)

		glLinkProgram(shaderProgram);

		checkProgramErrors(program: shaderProgram)
		checkGLError()
	}

	func initTextures() {
		glGenTextures(1, &texture)
		glActiveTexture(GLenum(GL_TEXTURE0))
		glBindTexture(GLenum(GL_TEXTURE_2D), texture)

		checkGLError()

		glTexParameterf(GLenum(GL_TEXTURE_2D), GLenum(GL_TEXTURE_MIN_FILTER), GLfloat(GL_NEAREST))
		glTexParameterf(GLenum(GL_TEXTURE_2D), GLenum(GL_TEXTURE_MAG_FILTER), GLfloat(GL_NEAREST))

		glTexParameterf(GLenum(GL_TEXTURE_2D), GLenum(GL_TEXTURE_WRAP_S), GLfloat(GL_REPEAT))
		glTexParameterf(GLenum(GL_TEXTURE_2D), GLenum(GL_TEXTURE_WRAP_T), GLfloat(GL_REPEAT))

		checkGLError()

		glTexImage2D(GLenum(GL_TEXTURE_2D), 0, GL_RGBA, 2, 2, 0, GLenum(GL_BGRA), GLenum(GL_UNSIGNED_BYTE), TextureBitmap)

		checkGLError()
	}

	init(context: NSOpenGLContext) {
		self.context = context

		initShaders()

		let vertexAttribPosition = GLuint(glGetAttribLocation(shaderProgram, "attrPos"))
		let vertexAttribUV = GLuint(glGetAttribLocation(shaderProgram, "attrUV"))
		let texcoordOffset = MemoryLayout<float3>.size

		glGenVertexArrays(1, &vertexArray)
		glBindVertexArray(vertexArray)

		checkGLError()

		glGenBuffers(1, &vertexBuffer)
		glBindBuffer(GLenum(GL_ARRAY_BUFFER), vertexBuffer)
		glBufferData(GLenum(GL_ARRAY_BUFFER),
			Vertices.count * MemoryLayout<Vertex>.stride,
			Vertices,
			GLenum(GL_STATIC_DRAW))

		checkGLError()

		glEnableVertexAttribArray(vertexAttribPosition)
		glVertexAttribPointer(vertexAttribPosition,
			3,
			GLenum(GL_FLOAT),
			GLboolean(UInt8(GL_FALSE)),
			GLsizei(MemoryLayout<Vertex>.stride),
			nil)

		glEnableVertexAttribArray(vertexAttribUV)
		glVertexAttribPointer(vertexAttribUV,
			2,
			GLenum(GL_FLOAT),
			GLboolean(UInt8(GL_FALSE)),
			GLsizei(MemoryLayout<Vertex>.stride),
			UnsafeRawPointer(bitPattern: texcoordOffset))

		checkGLError()

		glGenBuffers(1, &elementBuffer)
		glBindBuffer(GLenum(GL_ELEMENT_ARRAY_BUFFER), elementBuffer)
		glBufferData(GLenum(GL_ELEMENT_ARRAY_BUFFER),
			Indices.count * MemoryLayout<UInt16>.stride,
			Indices,
			GLenum(GL_STATIC_DRAW))

		checkGLError()

		glBindVertexArray(0)
		glBindBuffer(GLenum(GL_ARRAY_BUFFER), 0)
		glBindBuffer(GLenum(GL_ELEMENT_ARRAY_BUFFER), 0)

		checkGLError()

		initTextures()
	}

	func draw() {
//		glFrontFace(GLenum(GL_CW)
//		glDisable(GLenum(GL_CULL_FACE))

		glBindVertexArray(vertexArray)

		checkGLError()

		glUseProgram(shaderProgram)

		checkGLError()

		glActiveTexture(GLenum(GL_TEXTURE0))
		glBindTexture(GLenum(GL_TEXTURE_2D), texture)
		let textureLocation = glGetUniformLocation(shaderProgram, "textureSampler")
		glUniform1i(textureLocation, 0)

		checkGLError()

		glDrawElements(GLenum(GL_TRIANGLES),
					   GLsizei(Indices.count),
					   GLenum(GL_UNSIGNED_SHORT),
					   nil)

		checkGLError()
	}

	deinit {
		context.makeCurrentContext()
		glDeleteBuffers(1, &vertexBuffer)
		glDeleteBuffers(1, &vertexArray)
		glDeleteBuffers(1, &elementBuffer)
	}
}
