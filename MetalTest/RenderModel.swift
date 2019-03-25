import Metal

protocol RenderModel {
	func encode(encoder: MTLRenderCommandEncoder)
}
