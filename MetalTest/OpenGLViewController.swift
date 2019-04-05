import Cocoa
import OpenGL
import GLKit

class OpenGLView: NSOpenGLView {

	private var rect: GLRectangle!

	override init?(frame frameRect: NSRect, pixelFormat format: NSOpenGLPixelFormat?) {
		super.init(frame: frameRect, pixelFormat: format)
		initCommon()
	}

	required init?(coder decoder: NSCoder) {
		super.init(coder: decoder)
		initCommon()
	}

	override func awakeFromNib() {
		super.awakeFromNib()
	}

	func initCommon() {
		let attrs: [NSOpenGLPixelFormatAttribute] = [
//				NSOpenGLPixelFormatAttribute(NSOpenGLPFADoubleBuffer),

//				NSOpenGLPixelFormatAttribute(NSOpenGLPFADepthSize),
//				NSOpenGLPixelFormatAttribute(24),

				// Must specify the 3.2 Core Profile to use OpenGL 3.2
				NSOpenGLPixelFormatAttribute(NSOpenGLPFAOpenGLProfile),
				NSOpenGLPixelFormatAttribute(NSOpenGLProfileVersion3_2Core),

				0
		]
		let pf = NSOpenGLPixelFormat(attributes: attrs)!
		self.pixelFormat = pf
		self.openGLContext = NSOpenGLContext(format: pf, share: nil)
		self.openGLContext?.makeCurrentContext()

		do {
			rect = try GLRectangle(context: openGLContext!)
		} catch let error as NSError {
			NSLog(error.localizedDescription)
		}
	}

	override func reshape() {
		let frame = self.frame
		glViewport(GLsizei(frame.origin.x), GLsizei(frame.origin.y), GLsizei(frame.size.width), GLsizei(frame.size.height))
	}

	override func draw(_ rect: CGRect) {
		glClearColor(0, 0, 0, 0)
		glClear(GLbitfield(GL_COLOR_BUFFER_BIT))

		self.rect.draw()

		glFlush()
	}
}

class OpenGLViewController: NSViewController {

	@IBOutlet var glView: OpenGLView!

	override func viewDidLoad() {
		super.viewDidLoad()
		title = "OpenGL"
	}
}
