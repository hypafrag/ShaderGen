import Foundation

class SkyShader: SGGLSLShaderGen {
	func test() throws {
		//	float sunIntensity( float zenithAngleCosIn ) {
		//		float zenithAngleCos = clamp( zenithAngleCosIn, -1.0, 1.0 );
		//		return EE * max( 0.0, 1.0 - pow( e, -( ( cutoffAngle - acos( zenithAngleCos ) ) / steepness ) ) );
		//	}


		let lines: [SGShaderLine] = [
			VAR(.medium, .real, "zenithAngleCos"),
			V("zenithAngleCos") ^ clamp(V("zenithAngleCosIn"), C(-1.0), C(1.0)),
			RETURN(V("EE") * max(C(0.0), C(1.0) - pow(V("e"), -P(V("cutoffAngle") - acos(V("zenithAngleCos")) / V("steepness")))))
		]
		var code = ""
		for line in lines {
			code.append("\(line);\n")
		}
		NSLog(code)
		NSLog("")
	}
}
