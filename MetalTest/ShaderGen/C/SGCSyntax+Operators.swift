import Foundation

extension SGCExpressionTokenProtocol {
	func add(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) + \(r)")
	}

	func subtract(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) - \(r)")
	}

	func negative() -> SGAriphmeticExpressionTokenProtocol {
		if type(of: self) == SGCComplexExpressionToken.self {
			return SGCComplexExpressionToken("-(\(self))")
		}
		return SGCComplexExpressionToken("-\(self)")
	}

	func multiply(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) * \(r)")
	}

	func divide(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) / \(r)")
	}

	func assign(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		if type(of: self) == SGCComplexExpressionToken.self {
			fatalError("Invalid usage of assign operator")
		}
		return SGCComplexExpressionToken("\(self) = \(rhs)")
	}
}
