import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordResponse: Hashable, Sendable, JSON.Coded {
        @Named("keywordId")
        public var keywordId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        public var bid: Bol.Advertising.Bid
        @Named("matchType")
        public var matchType: Bol.Advertising.KeywordResponse.MatchType
        public var state: Bol.Advertising.KeywordResponse.State
        public var constraints: [String]
        @Named("keywordText")
        public var keywordText: String

        public init(
            keywordId: String,
            adGroupId: String,
            campaignId: String,
            bid: Bol.Advertising.Bid,
            matchType: Bol.Advertising.KeywordResponse.MatchType,
            state: Bol.Advertising.KeywordResponse.State,
            constraints: [String],
            keywordText: String
        ) {
            self.keywordId = keywordId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.bid = bid
            self.matchType = matchType
            self.state = state
            self.constraints = constraints
            self.keywordText = keywordText
        }
    }
}

extension Bol.Advertising.KeywordResponse.MatchType {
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

extension Bol.Advertising.KeywordResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "ARCHIVED": .archived
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .archived: "ARCHIVED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.KeywordResponse {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case phrase
        case other(String)
    }
}

extension Bol.Advertising.KeywordResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}
