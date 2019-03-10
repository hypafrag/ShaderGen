//
//  Rectangle.swift
//  MetalTest
//
//  Created by Dmitry Dyachenko on 10/03/2019.
//  Copyright © 2019 coons.club. All rights reserved.
//

import simd
import Metal
import MetalKit

typealias Vertex = (float3, float2)

private let Vertices: [Vertex] = [
	(
		float3(-0.5, 0.5, 0.0),
		float2(0.0, 0.0)
	), (
		float3(-0.5, -0.5, 0.0),
		float2(0.0, 8.0)
	), (
		float3(0.5, -0.5, 0.0),
		float2(8.0, 8.0)
	), (
		float3(0.5, 0.5, 0.0),
		float2(8.0, 0.0)
	)
]

private let Indices: [Int16] = [
	0, 1, 2,
	2, 3, 0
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

		let bitmap: [UInt32] = [
			0xFFFFFFFF, 0xFF000000,
			0xFF000000, 0xFFFFFFFF
		]

		let td = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: 2, height: 2, mipmapped: false)
		texture = device.makeTexture(descriptor: td)
		texture.replace(region: MTLRegionMake2D(0, 0, 2, 2), mipmapLevel: 0, withBytes: bitmap, bytesPerRow: MemoryLayout<UInt32>.stride * 2)

		vertexBuffer = device.makeBuffer(bytes: Vertices, length: Vertices.count * MemoryLayout<Vertex>.stride, options: [])
		indexBuffer = device.makeBuffer(bytes: Indices, length: Indices.count * MemoryLayout<Int16>.stride, options: [])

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

		let library = device.makeDefaultLibrary()!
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
