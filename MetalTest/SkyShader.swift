import Foundation

class SkyShader: SGShader {
	func sunIntensity() -> (SGFunctionDeclarationTokenProtocol, SGScopeProtocol) {
		let EE = V("EE")
		let e = V("e")
		let cutoffAngle = V("cutoffAngle")
		let zenithAngleCosIn = V("zenithAngleCosIn")
		let zenithAngleCos = V("zenithAngleCos")
		let steepness = V("steepness")

		return (
			FUNC(.medium, .real, "sunIntensity", [(.medium, .real, "\(zenithAngleCosIn)")]),
			S([
				VAR(.medium, .real, "\(zenithAngleCos)"),

				zenithAngleCos <- clamp(zenithAngleCosIn, C(-1.0), C(1.0)),
				RETURN(EE * max(C(0.0), C(1.0) - pow(e, -((cutoffAngle - acos(zenithAngleCos)) / steepness))))
			])
		)
	}

	override func globalConsts() -> SGConstsDefinition {
		return [
			"cameraPos": (.medium, .vec3, (0.0, 0.0, 0.0)),

			"up": (.medium, .vec3, (0.0, 1.0, 0.0)),

			// constants for atmospheric scattering
			"e": (.medium, .real, 2.71828182845904523536028747135266249775724709369995957),
			"pi": (.medium, .real, 3.141592653589793238462643383279502884197169),

			// wavelength of used primaries, according to preetham
			"lambda": (.medium, .vec3, (680E-9, 550E-9, 450E-9)),
			// this pre-calcuation replaces older TotalRayleigh(vec3 lambda) function:
			// (8.0 * pow(pi, 3.0) * pow(pow(n, 2.0) - 1.0, 2.0) * (6.0 + 3.0 * pn)) / (3.0 * N * pow(lambda, vec3(4.0)) * (6.0 - 7.0 * pn))
			"totalRayleigh": (.medium, .vec3, (5.804542996261093E-6, 1.3562911419845635E-5, 3.0265902468824876E-5)),

			// mie stuff
			// K coefficient for the primaries
			"v": (.medium, .real, 4.0),
			"K": (.medium, .vec3, (0.686, 0.678, 0.666)),
			// MieConst = pi * pow( ( 2.0 * pi ) / lambda, vec3( v - 2.0 ) ) * K
			"MieConst": (.medium, .vec3, (1.8399918514433978E14, 2.7798023919660528E14, 4.0790479543861094E14)),

			// earth shadow hack
			// cutoffAngle = pi / 1.95;
			"cutoffAngle": (.medium, .real, 1.6110731556870734),
			"steepness": (.medium, .real, 1.5),
			"EE": (.medium, .real, 1000.0),

			// constants for atmospheric scattering
			"n": (.medium, .real, 1.0003), // refractive index of air
			"N": (.medium, .real, 2.545E25), // number of molecules per unit volume for air at
			// 288.15K and 1013mb (sea level -45 celsius)

			// optical length at zenith for molecules
			"rayleighZenithLength": (.medium, .real, 8.4E3),
			"mieZenithLength": (.medium, .real, 1.25E3),
			// 66 arc seconds -> degrees, and the cosine of that
			"sunAngularDiameterCos": (.medium, .real, 0.999956676946448443553574619906976478926848692873900859324),
			// 3.0 / ( 16.0 * pi )
			"THREE_OVER_SIXTEENPI": (.medium, .real, 0.05968310365946075),
			// 1.0 / ( 4.0 * pi )
			"ONE_OVER_FOURPI": (.medium, .real, 0.07957747154594767),
		]
	}

	override func functions() -> [SGFunctionDefinition] {
		return [
			sunIntensity()
		]
	}

	override func vertexShaderIn() -> SGVariablesDeclaration {
		return [
			"vWorldPosition": (.medium, .vec3, nil),
			"vSunDirection": (.medium, .vec3, nil),
			"vSunfade": (.medium, .real, nil),
			"vBetaR": (.medium, .vec3, nil),
			"vBetaM": (.medium, .vec3, nil),
			"vSunE": (.medium, .real, nil),
		]
	}

	override func vertexFunction() -> SGScopeProtocol {
		return S([
			SGPosition.x <- C(1.0),
			SGPosition.y <- C(2.0),
			SGPosition.z <- C(3.0),
			SGPosition.w <- C(4.0),
		])
	}
}
