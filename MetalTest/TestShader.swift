import Foundation

class TestShader: SGShader {
	override func fragmentUniforms() -> SGVariablesDeclaration {
		return [
			"time": (.medium, .real, nil),
			"mouse": (.medium, .vec2, nil),
			"resolution": (.medium, .vec2, nil),
		]
	}

	override func fragmentFunction() -> SGScopeProtocol {
		let time = V("time")
		let resolution = VV("resolution")

		let p = VV("p")
		let l = V("l")

		return S([
			VAR(.medium, .vec2, "\(p)"),
			VAR(.medium, .real, "\(l)"),

			p <- (SGFragPosition.xy * C(2.0) - resolution) / min(resolution.x, resolution.y),
			l <- C(0.1) * abs(sin(time)) / length(p),
			SGFragColor <- CV4(.medium, xyz: CV3(.medium, l, l, l), w: C(2.0))
		])
	}
}
