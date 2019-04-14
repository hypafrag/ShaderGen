import Foundation

/*

// http://glslsandbox.com/e#53723.0

uniform vec2  resolution;
uniform vec2  mouse;
uniform float time;

vec2 mouse2 = mouse*2.0-1.0;

#define RADIANS 0.017453292

float eye(vec3 p) {
return length(p) - 1.0;
}

vec3 texture(vec3 n) {
vec3 e = normalize(vec3(mouse2.x, mouse2.y, -1.0)) - n;
float r = length(e);

float iris = 0.33;
float pupil = 0.11;

if(r<iris) {
r *=2.5;
float d = smoothstep(-5.0, 5.0, min(sin(e.y*4.0/e.x*3.1431)-0.74, cos(e.x*3.1432/e.y*3.14321)-1.2))*2.0;

if(r < pupil) return vec3(0.0);

float s = r-pupil;

vec3 c = mix(mix(vec3(0.0), mix(vec3(0.0, 0.28, 0.45)*5.0, vec3(0.0, 0.31, 0.55)*2.5 , abs(sin(d*0.4 + (s-pupil)/(iris-pupil)))*0.5+1.5),
abs(sin((r-pupil)/(iris-pupil)))), vec3(1.0), 1.0-smoothstep(0.0, 1.0, 1.0-(s-pupil)/s*0.25));
return c;
}

return mix(vec3(0.3),vec3(1.0), smoothstep(0.0, 1.0, (r-iris)/0.02));
}

void main()
{
vec2 uv = ((gl_FragCoord.xy / resolution.xy) * 2.0 - 1.0);
float t = time;
float aspect = resolution.x / resolution.y;
float fov    = tan( 70.0 * RADIANS * 0.5);
vec3 origin = vec3(0.0, 0.0, -2.0);
vec3 dir = normalize( vec3( uv.x * aspect * fov, uv.y * fov, 1.0) );
vec3 ray = origin;
float d;
for(int i=0;i<15;i++)
{
d = eye(ray);
ray += dir * d;
}
vec3 n = normalize(sin(ray));
vec3 e = normalize(vec3(mouse.x*2.0-1.0, mouse.y*2.0-1.0, -1.0)) - n;
vec3 c = texture(normalize(n));
float s = 1.0 - length(vec3(0.0, 0.0, -1.0) - n) * length(e);
vec4 ccc =vec4(vec3(c*s), 1.0);
gl_FragColor = ccc;

}

*/

class EyeShader: SGShader {
	lazy var resolution = VV("resolution")
	lazy var mouse = VV("mouse")
	lazy var time = V("time")
	lazy var RADIANS = V("RADIANS")

	override func globalConsts() -> SGConstsDefinition {
		return [
			"\(RADIANS)": (.medium, .real, 0.017453292)
		]
	}

	override func fragmentUniforms() -> SGVariablesDeclaration {
		return [
			"\(resolution)": (.medium, .vec2, nil),
			"\(mouse)": (.medium, .vec2, nil),
			"\(time)": (.medium, .real, nil),
		]
	}

	lazy var textureFunc = F("texture")

	func textureFuncDef() -> (SGFunctionDeclarationTokenProtocol, SGScopeProtocol) {
		let n = VV("n")
		let e = VV("e")
		let r = VV("r")

		let mouse2 = VV("mouse2")

		let iris = V("iris")
		let pupil = V("pupil")
		let d = V("d")
		let s = V("s")
		let c = V("c")

		return (
			FUNC(.medium, .vec3, "\(textureFunc)", [(.medium, .vec3, "\(n)")]),
			S([
				VAR(.medium, .vec3, "\(e)"),
				VAR(.medium, .real, "\(r)"),
				VAR(.medium, .vec2, "\(mouse2)"),
				VAR(.medium, .real, "\(iris)", 0.33),
				VAR(.medium, .real, "\(pupil)", 0.11),

				mouse2 <- mouse * C(2.0) - C(1.0),
				e <- normalize(CV3(.medium, mouse2.x, mouse2.y, C(-1.0))) - n,
				r <- length(e),
				IF (r < iris, S([
					r <- r * C(2.5),

					VAR(.medium, .real, "\(d)"),
					d <- smoothstep(C(-5.0), C(5.0), min(sin(e.y * C(4.0) / e.x * C(3.1431)) - C(0.74), cos(e.x * C(3.1431) / e.y * C(3.14321)) - C(1.2))) * C(2.0),

					IF (r < pupil, S([
						RETURN(CV3(.medium, C(0.0), C(0.0), C(0.0)))
					])),

					VAR(.medium, .real, "\(s)"),
					s <- r - pupil,

					VAR(.medium, .vec3, "\(c)"),
					c <- mix(
						mix(
							CV3(.medium, C(0.0), C(0.0), C(0.0)),
							mix(
								CV3(.medium, C(0.0), C(0.28), C(0.45)) * C(5.0),
								CV3(.medium, C(0.0), C(0.31), C(0.55)) * C(2.5),
								abs(sin(d * C(0.4) + (s - pupil) / (iris - pupil))) * C(0.5) + C(1.5)
							),
							abs(sin((r - pupil) / (iris - pupil)))
						),
						CV3(.medium, C(1.0), C(1.0), C(1.0)),
						C(1.0) - smoothstep(C(0.0), C(1.0), C(1.0) - (s - pupil) / s * C(0.25))
					),

					RETURN(c)

				])),

				RETURN(
					mix(
						CV3(.medium, C(0.3), C(0.3), C(0.3)),
						CV3(.medium, C(1.0), C(1.0), C(1.0)),
						smoothstep(C(0.0), C(1.0), (r - iris) / C(0.02))
					)
				)
			])
		)
	}

	func texture(_ n: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return textureFunc.call(n)
	}

	lazy var eyeFunc = F("eye")

	func eyeFuncDef() -> (SGFunctionDeclarationTokenProtocol, SGScopeProtocol) {
		let p = V("p")
		return (
			FUNC(.medium, .real, "\(eyeFunc)", [(.medium, .vec3, "\(p)")]),
			S([
				RETURN(length(p) - C(1.0))
			])
		)
	}

	func eye(_ p: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		return eyeFunc.call(p)
	}

	override func functions() -> [SGFunctionDefinition] {
		return [
			eyeFuncDef(),
			textureFuncDef()
		]
	}

	override func fragmentFunction() -> SGScopeProtocol {
		let uv = VV("uv")
		let aspect = V("aspect")
		let fov = V("fov")
		let origin = VV("origin")
		let dir = VV("dir")
		let ray = VV("ray")
		let d = V("d")
		let n = VV("n")
		let e = VV("e")
		let c = VV("c")
		let s = V("s")
		let ccc = VV("ccc")

		return S([
			VAR(.medium, .vec2, "\(uv)"),
			VAR(.medium, .real, "\(aspect)"),
			VAR(.medium, .real, "\(fov)"),
			VAR(.medium, .vec3, "\(origin)"),
			VAR(.medium, .vec3, "\(dir)"),
			VAR(.medium, .vec3, "\(ray)"),
			VAR(.medium, .real, "\(d)"),
			VAR(.medium, .vec3, "\(n)"),
			VAR(.medium, .vec3, "\(e)"),
			VAR(.medium, .vec3, "\(c)"),
			VAR(.medium, .real, "\(s)"),
			VAR(.medium, .vec4, "\(ccc)"),

			uv <- (SGFragPosition.xy / resolution.xy) * C(2.0) - C(1.0),
			aspect <- resolution.x / resolution.y,
			fov <- tan(C(70.0) * RADIANS * C(0.5)),
			origin <- CV3(.medium, C(0.0), C(0.0), C(-2.0)),

			dir <- normalize(CV3(.medium, uv.x * aspect * fov, uv.y * fov, C(1.0))),
			ray <- origin,
			SGGLSLControlStructureToken("for(int i=0;i<15;i++)"),
			S([
				d <- eye(ray),
				ray <- ray + dir * d,
			]),

			n <- normalize(sin(ray)),
			e <- normalize(CV3(.medium, mouse.x * C(2.0) - C(1.0), mouse.y * C(2.0) - C(1.0), C(-1.0))) - n,
			c <- texture(normalize(n)),
			s <- C(1.0) - length(CV3(.medium, C(0.0), C(0.0), C(-1.0)) - n) * length(e),
			ccc <- CV4(.medium, xyz: c * s, w: C(1.0)),
			SGFragColor <- ccc
		])
	}
}
