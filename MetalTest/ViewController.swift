//
//  ViewController.swift
//  MetalTest
//
//  Created by Dmitry Dyachenko on 10/03/2019.
//  Copyright © 2019 coons.club. All rights reserved.
//

import Cocoa
import MetalKit

class ViewController: NSViewController {

	@IBOutlet var metalView: MTKView!

	private var metalDevice: MTLDevice!
	private var metalCommandQueue: MTLCommandQueue!
	private var metalCommandBuffer: MTLCommandBuffer!
	private var mainMetalCommandEncoder: MTLParallelRenderCommandEncoder!
	private var metalCommandEncoder1: MTLRenderCommandEncoder!
	private var metalCommandEncoder2: MTLRenderCommandEncoder!

	private var rect: Rectangle!

	override func viewDidLoad() {
		super.viewDidLoad()

		metalView.isPaused = true
		metalView.enableSetNeedsDisplay = true

		metalDevice = MTLCreateSystemDefaultDevice()
		metalView.device = metalDevice
		metalView.delegate = self
		metalCommandQueue = metalDevice.makeCommandQueue()

		do {
			rect = try Rectangle(device: metalDevice)
		} catch let error as NSError {
			NSLog(error.localizedDescription)
		}
	}

	func encode() {
		metalCommandBuffer = metalCommandQueue.makeCommandBuffer()
		mainMetalCommandEncoder = metalCommandBuffer.makeParallelRenderCommandEncoder(descriptor: metalView.currentRenderPassDescriptor!)
		metalCommandEncoder1 = mainMetalCommandEncoder.makeRenderCommandEncoder()
		metalCommandEncoder2 = mainMetalCommandEncoder.makeRenderCommandEncoder()
		rect.encode(encoder: metalCommandEncoder1)
	}

	func present() {
		metalCommandEncoder1.endEncoding()
		metalCommandEncoder2.endEncoding()
		mainMetalCommandEncoder.endEncoding()
		metalCommandBuffer.present(metalView.currentDrawable!)
		metalCommandBuffer.commit()
	}
}

extension ViewController: MTKViewDelegate {
	func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) {
		
	}

	func draw(in view: MTKView) {
		self.encode()
		self.present()
	}


}
