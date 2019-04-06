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
	}
}
