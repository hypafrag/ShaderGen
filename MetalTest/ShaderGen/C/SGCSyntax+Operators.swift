import Foundation

extension SGCExpressionTokenProtocol {
	func add(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) + \(r)")
	}

	func subtract(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) - \(r)")
	}

	func negative() -> SGExpressionTokenProtocol {
		if type(of: self) == SGCComplexExpressionToken.self {
			return SGCComplexExpressionToken("-(\(self))")
		}
		return SGCComplexExpressionToken("-\(self)")
	}

	func multiply(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) * \(r)")
	}

	func divide(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return SGCComplexExpressionToken("\(l) / \(r)")
	}

	func assign(rhs: SGExpressionTokenProtocol) -> SGExpressionTokenProtocol {
		if type(of: self) == SGCComplexExpressionToken.self {
			fatalError("Invalid usage of assign operator")
		}
		return SGCComplexExpressionToken("\(self) = \(rhs)")
	}
}
