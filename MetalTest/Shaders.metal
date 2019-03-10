#include <metal_stdlib>
using namespace metal;

struct ProjectionUniforms {
	float4x4 projectionMatrix;
};

struct ColorUniforms {
	float4 color;
};

struct VertexVSIn {
	float4 position [[attribute(0)]];
	float2 uv [[attribute(1)]];
};

struct VertexVSOut {
	float4 position [[position]];
	float2 uv;
};

template <typename T>
T fromGamma(T v) {
	return pow(v, 1.0 / 2.2);
}

vertex VertexVSOut vs(const VertexVSIn vertexIn [[stage_in]]/*,
								 constant ColorUniforms &uniforms [[buffer(1)]]*/) {
	VertexVSOut vertexOut;
	vertexOut.position = /*uniforms.projectionMatrix **/ vertexIn.position;
	vertexOut.uv = vertexIn.uv;
	return vertexOut;
}

fragment half4 fs(VertexVSOut vertexIn [[stage_in]],
				  sampler sampler2d [[sampler(0)]],
				  texture2d<float> texture [[texture(0)]]) {
	float4 color = fromGamma(texture.sample(sampler2d, vertexIn.uv));
	return half4(color.r, color.g, color.b, 1);
//	return half4(0, 0, 1, 1);
}
