public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var violations: [Bol.Advertising.Violation]

        public init(index: Int64, violations: [Bol.Advertising.Violation]) {
            self.index = index
            self.violations = violations
        }
    }
}
