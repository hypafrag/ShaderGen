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
typealias SGConstDefinition = (Precision, Type, Any)
typealias SGConstsDefinition = [Symbol: SGConstDefinition]
typealias SGFuncArgsDeclaration = [(Precision, Type, Symbol)]
typealias SGFuncDeclaration = (Precision, Type, SGFuncArgsDeclaration)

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
