public import Bol
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var title: String?
        public var detail: String?
        public var violations: [Bol.Advertising.Failure.Violation]?

        public init(title: String? = nil, detail: String? = nil, violations: [Bol.Advertising.Failure.Violation]? = nil) {
            self.title = title
            self.detail = detail
            self.violations = violations
        }
    }
}
