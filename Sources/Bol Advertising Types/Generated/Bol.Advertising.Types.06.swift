import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateKeywordSchema: Hashable, Sendable, JSON.Coded {
        @Named("keywordText")
        public var keywordText: String
        @Named("adGroupId")
        public var adGroupId: String
        public var bid: Bol.Advertising.Bid
        public var state: Bol.Advertising.CreateKeywordSchema.State
        @Named("matchType")
        public var matchType: Bol.Advertising.CreateKeywordSchema.MatchType

        public init(keywordText: String, adGroupId: String, bid: Bol.Advertising.Bid, state: Bol.Advertising.CreateKeywordSchema.State, matchType: Bol.Advertising.CreateKeywordSchema.MatchType) {
            self.keywordText = keywordText
            self.adGroupId = adGroupId
            self.bid = bid
            self.state = state
            self.matchType = matchType
        }
    }
}

extension Bol.Advertising.CreateKeywordSchema.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.CreateKeywordSchema.MatchType {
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

extension Bol.Advertising.CreateKeywordSchema {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

extension Bol.Advertising.CreateKeywordSchema {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case phrase
        case other(String)
    }
}
