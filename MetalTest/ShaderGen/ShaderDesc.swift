//
//  ShaderDesc.swift
//  MetalTest
//
//  Created by Dmitry Dyachenko on 13/03/2019.
//  Copyright © 2019 coons.club. All rights reserved.
//

import Foundation
import simd

enum Type: Int {
	case int
	case real
	case vec2
	case vec3
	case vec4
}

typealias IntT = Int
typealias RealT = Double
typealias Vec2RT = (RealT, RealT)
typealias Vec3RT = (RealT, RealT, RealT)
typealias Vec4RT = (RealT, RealT, RealT, RealT)

enum Precision: Int {
	case low
	case medium
	case high
}

typealias Symbol = String
typealias SGVariableDeclaration = (Precision, Type, Any?)
typealias SGVariablesDeclaration = [Symbol: SGVariableDeclaration]
typealias SGConstDeclaration = (Precision, Type, Any)
typealias SGConstsDeclaration = [Symbol: SGConstDeclaration]

func metalReal(for precision: Precision) -> String {
	switch precision {
	case .low:
		return "half"
	case .medium:
		return "float"
	case .high:
		return "double"
	}
}

func metalSuffix(for type: Type) -> String {
	switch type {
	case .int:
		return ""
	case .real:
		return ""
	case .vec2:
		return "2"
	case .vec3:
		return "3"
	case .vec4:
		return "4"
	}
}

func metalType(_ type: Type, with precision: Precision) -> String {
	return "\(metalReal(for: precision))\(metalSuffix(for: type))"
}

//func swiftType(_ type: Type) -> Any {
//	switch type {
//	case .int:
//		return Int.self
//	case .real:
//		return Float.self
//	case .vec2:
//		return float2.self
//	case .vec3:
//		return float3.self
//	case .vec4:
//		return float4.self
//	}
//}

func createMTL(vsVarying: SGVariablesDeclaration) -> String {
	var result = "\tstruct VertexVSIn {\n"
	for (symbol, (precision, type, _)) in vsVarying {
		result.append("\t\t\(metalType(type, with: precision)) \(symbol);\n")
	}
	result.append("\t};\n")
	return result
}

func createShaders() throws {
	let varying: SGVariablesDeclaration = [
		"vWorldPosition": (.medium, .vec3, nil),
		"vSunDirection": (.medium, .vec3, nil),
		"vSunfade": (.medium, .real, nil),
		"vBetaR": (.medium, .vec3, nil),
		"vBetaM": (.medium, .vec3, nil),
		"vSunE": (.medium, .real, nil),
	]

	let vertConsts: SGConstsDeclaration = [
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
	]

	let fragConsts: SGConstsDeclaration = [
		"cameraPos": (.medium, .vec3, (0.0, 0.0, 0.0)),

		// constants for atmospheric scattering
		"pi": (.medium, .real, 3.141592653589793238462643383279502884197169),
		"n": (.medium, .real, 1.0003), // refractive index of air
		"N": (.medium, .real, 2.545E25), // number of molecules per unit volume for air at
		// 288.15K and 1013mb (sea level -45 celsius)

		// optical length at zenith for molecules
		"rayleighZenithLength": (.medium, .real, 8.4E3),
		"mieZenithLength": (.medium, .real, 1.25E3),
		"up": (.medium, .vec3, (0.0, 1.0, 0.0)),
		// 66 arc seconds -> degrees, and the cosine of that
		"sunAngularDiameterCos": (.medium, .real, 0.999956676946448443553574619906976478926848692873900859324),
		// 3.0 / ( 16.0 * pi )
		"THREE_OVER_SIXTEENPI": (.medium, .real, 0.05968310365946075),
		// 1.0 / ( 4.0 * pi )
		"ONE_OVER_FOURPI": (.medium, .real, 0.07957747154594767),
	]

	let mtlS = createMTL(vsVarying: varying)
	let glsl = SkyShader()
	let glV = glsl.create(varying: varying)
	let glVC = try glsl.create(consts: vertConsts)
	let glFC = try glsl.create(consts: fragConsts)

	try glsl.test()

	NSLog(mtlS)
	NSLog(glV)
	NSLog(glVC)
	NSLog(glFC)
	NSLog("")
}
