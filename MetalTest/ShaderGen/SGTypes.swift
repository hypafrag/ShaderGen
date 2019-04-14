import Foundation
import simd

enum SGType: Int {
	case int
	case real
	case vec2
	case vec3
	case vec4
}

typealias SGInt = Int
typealias SGReal = Double
typealias SGVec2 = (SGReal, SGReal)
typealias SGVec3 = (SGReal, SGReal, SGReal)
typealias SGVec4 = (SGReal, SGReal, SGReal, SGReal)

enum SGPrecision: Int {
	case low
	case medium
	case high
}

enum SGVaryingSemantics: Int {
	case position
}

typealias SGSymbol = String

extension SGSymbol: SGExpressionTokenProtocol {
	func string(for scope: SGScopeId?) -> String {
		return description
	}
}

typealias SGVariableDeclaration = (SGPrecision, SGType, Any?)
typealias SGVariablesDeclaration = [SGSymbol: SGVariableDeclaration]

typealias SGSamplerDeclaration = ()
typealias SGSamplersDeclaration = [SGSymbol: SGSamplerDeclaration]

typealias SGVaryingDeclaration = (SGPrecision, SGType, SGVaryingSemantics?)
typealias SGVaryingsDeclaration = [SGSymbol: SGVaryingDeclaration]

typealias SGConstDefinition = (SGPrecision, SGType, Any)
typealias SGConstsDefinition = [SGSymbol: SGConstDefinition]

typealias SGFuncArgsDeclaration = [(SGPrecision, SGType, SGSymbol)]
typealias SGFuncDeclaration = (SGPrecision, SGType, SGFuncArgsDeclaration)
