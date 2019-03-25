import Cocoa

@NSApplicationMain
class AppDelegate: NSObject, NSApplicationDelegate {

	func applicationDidFinishLaunching(_ aNotification: Notification) {
		do {
			let glsl = TestShader(generator: SGGLSLShaderGen())
			let code = try glsl.generate() as! SGGLSLShaderCode
			do {
				try code.vsCode.write(to: URL(fileURLWithPath: "/Users/hypafrag/Desktop/shader.vert"), atomically: true, encoding: .utf8)
				try code.fsCode.write(to: URL(fileURLWithPath: "/Users/hypafrag/Desktop/shader.frag"), atomically: true, encoding: .utf8)
			} catch let error {
				NSLog("\(error)")
			}
		} catch let error {
			NSLog("\(error)")
		}
	}
}
