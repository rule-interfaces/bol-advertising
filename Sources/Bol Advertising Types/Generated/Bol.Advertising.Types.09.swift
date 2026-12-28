import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeKeywordSuccess: Hashable, Sendable, JSON.Coded {
        @Named("negativeKeywordId")
        public var negativeKeywordId: String
        public var index: Int64
        @Named("negativeKeyword")
        public var negativeKeyword: Bol.Advertising.NegativeKeywordResponse

        public init(negativeKeywordId: String, index: Int64, negativeKeyword: Bol.Advertising.NegativeKeywordResponse) {
            self.negativeKeywordId = negativeKeywordId
            self.index = index
            self.negativeKeyword = negativeKeyword
        }
    }
}
