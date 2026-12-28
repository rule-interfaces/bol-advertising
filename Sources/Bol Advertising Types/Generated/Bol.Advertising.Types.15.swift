import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpressionSuccess: Hashable, Sendable, JSON.Coded {
        @Named("expressionId")
        public var expressionId: String
        public var index: Int64
        public var expression: Bol.Advertising.ExpressionResponse

        public init(expressionId: String, index: Int64, expression: Bol.Advertising.ExpressionResponse) {
            self.expressionId = expressionId
            self.index = index
            self.expression = expression
        }
    }
}
