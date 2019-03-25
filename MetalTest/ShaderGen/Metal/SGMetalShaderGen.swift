import Foundation

class SGMetalShaderGen {
	func metalReal(for precision: SGPrecision) -> SGSymbol {
		switch precision {
		case .low:
			return "half"
		case .medium:
			return "float"
		case .high:
			return "double"
		}
	}

	func metalSuffix(for type: SGType) -> String {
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

	func metalType(_ type: SGType, with precision: SGPrecision) -> String {
		return "\(metalReal(for: precision))\(metalSuffix(for: type))"
	}

	func createMTL(vsVarying: SGVariablesDeclaration) -> String {
		var result = "\tstruct VertexVSIn {\n"
		for (symbol, (precision, type, _)) in vsVarying {
			result.append("\t\t\(metalType(type, with: precision)) \(symbol);\n")
		}
		result.append("\t};\n")
		return result
	}
}
