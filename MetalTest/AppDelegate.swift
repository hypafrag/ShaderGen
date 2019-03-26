import Cocoa

@NSApplicationMain
class AppDelegate: NSObject, NSApplicationDelegate {

	func applicationDidFinishLaunching(_ aNotification: Notification) {
		do {
			let glsl = TestShader(generator: SGGLSLShaderGen())
			let glslCode = try glsl.generate() as! SGGLSLShaderCode
			do {
				try glslCode.vsCode.write(to: URL(fileURLWithPath: "/Users/hypafrag/Desktop/shader.vert"), atomically: true, encoding: .utf8)
				try glslCode.fsCode.write(to: URL(fileURLWithPath: "/Users/hypafrag/Desktop/shader.frag"), atomically: true, encoding: .utf8)
			} catch let error {
				NSLog("\(error)")
			}

			let metal = TestShader(generator: SGMetalShaderGen())
			let metalCode = try metal.generate() as! SGMetalShaderCode
			do {
				try metalCode.code.write(to: URL(fileURLWithPath: "/Users/hypafrag/Desktop/shader.metal"), atomically: true, encoding: .utf8)
			} catch let error {
				NSLog("\(error)")
			}
		} catch let error {
			NSLog("\(error)")
		}
	}
}
