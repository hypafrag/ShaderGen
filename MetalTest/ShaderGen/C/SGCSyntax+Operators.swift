import Foundation

extension SGCExpressionTokenProtocol {
	private func prioritize(_ lhs: SGExpressionTokenProtocol, _ rhs: SGExpressionTokenProtocol) -> (String, String) {
		let l = type(of: self) == SGCComplexExpressionToken.self
			? "(\(self))"
			: "\(self)"

		let r = type(of: rhs) == SGCComplexExpressionToken.self
			? "(\(rhs))"
			: "\(rhs)"

		return (l, r)
	}

	func add(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let (l, r) = prioritize(self, rhs)
		return SGCComplexExpressionToken("\(l) + \(r)")
	}

	func subtract(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let (l, r) = prioritize(self, rhs)
		return SGCComplexExpressionToken("\(l) - \(r)")
	}

	func negative() -> SGAriphmeticExpressionTokenProtocol {
		if type(of: self) == SGCComplexExpressionToken.self {
			return SGCComplexExpressionToken("-(\(self))")
		}
		return SGCComplexExpressionToken("-\(self)")
	}

	func multiply(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let (l, r) = prioritize(self, rhs)
		return SGCComplexExpressionToken("\(l) * \(r)")
	}

	func divide(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let (l, r) = prioritize(self, rhs)
		return SGCComplexExpressionToken("\(l) / \(r)")
	}

	func assign(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		if type(of: self) == SGCComplexExpressionToken.self {
			fatalError("Invalid usage of assign operator")
		}
		return SGCComplexExpressionToken("\(self) = \(rhs)")
	}

	func less(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let (l, r) = prioritize(self, rhs)
		return SGCComplexExpressionToken("\(l) < \(r)")
	}

	func more(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let (l, r) = prioritize(self, rhs)
		return SGCComplexExpressionToken("\(l) > \(r)")
	}

	func equal(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let (l, r) = prioritize(self, rhs)
		return SGCComplexExpressionToken("\(l) == \(r)")
	}

	func lessOrEqual(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let (l, r) = prioritize(self, rhs)
		return SGCComplexExpressionToken("\(l) <= \(r)")
	}

	func moreOrEqual(rhs: SGAriphmeticExpressionTokenProtocol) -> SGAriphmeticExpressionTokenProtocol {
		let (l, r) = prioritize(self, rhs)
		return SGCComplexExpressionToken("\(l) >= \(r)")
	}
}
