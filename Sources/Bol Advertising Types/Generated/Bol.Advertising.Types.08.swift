import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNegativeKeywordSchema: Hashable, Sendable, JSON.Coded {
        @Named("keywordText")
        public var keywordText: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("matchType")
        public var matchType: Bol.Advertising.CreateNegativeKeywordSchema.MatchType

        public init(keywordText: String, adGroupId: String, matchType: Bol.Advertising.CreateNegativeKeywordSchema.MatchType) {
            self.keywordText = keywordText
            self.adGroupId = adGroupId
            self.matchType = matchType
        }
    }
}

extension Bol.Advertising.CreateNegativeKeywordSchema.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXACT": .exact
            case "PHRASE": .phrase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "EXACT"
        case .phrase: "PHRASE"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.CreateNegativeKeywordSchema {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case phrase
        case other(String)
    }
}
