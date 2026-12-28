public import Bol
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Violation: JSON.Coded, Hashable, Sendable {
        public var name: String?
        public var reason: String?

        public init(name: String? = nil, reason: String? = nil) {
            self.name = name
            self.reason = reason
        }
    }
}
