import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeKeywordResponse: Hashable, Sendable, JSON.Coded {
        @Named("negativeKeywordId")
        public var negativeKeywordId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        @Named("matchType")
        public var matchType: Bol.Advertising.NegativeKeywordResponse.MatchType
        @Named("keywordText")
        public var keywordText: String

        public init(negativeKeywordId: String, adGroupId: String, campaignId: String, matchType: Bol.Advertising.NegativeKeywordResponse.MatchType, keywordText: String) {
            self.negativeKeywordId = negativeKeywordId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.matchType = matchType
            self.keywordText = keywordText
        }
    }
}

extension Bol.Advertising.NegativeKeywordResponse.MatchType {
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

extension Bol.Advertising.NegativeKeywordResponse {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case phrase
        case other(String)
    }
}
