import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordSuccess: Hashable, Sendable, JSON.Coded {
        @Named("keywordId")
        public var keywordId: String
        public var index: Int64
        public var keyword: Bol.Advertising.KeywordResponse

        public init(keywordId: String, index: Int64, keyword: Bol.Advertising.KeywordResponse) {
            self.keywordId = keywordId
            self.index = index
            self.keyword = keyword
        }
    }
}
