import Cocoa

@NSApplicationMain
class AppDelegate: NSObject, NSApplicationDelegate {

	func applicationDidFinishLaunching(_ aNotification: Notification) {
		do {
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

		let glsl = EyeShader(generator: SGGLSLShaderGen())
		let code = try! glsl.generate() as! SGGLSLShaderCode
		do {
			try code.fsCode.write(to: URL(fileURLWithPath: "/Users/hypafrag/Desktop/tex.glsl"), atomically: true, encoding: .utf8)
		} catch let error {
			NSLog("\(error)")
		}
	}
}
