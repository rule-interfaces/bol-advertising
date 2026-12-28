public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API.Keywords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.Keywords.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.Keywords.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/keywords/list"
        HTTP.Body.json(BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.Keywords.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.Keywords.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.Keywords.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Keywords.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var keywords: [BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords]

        public init(keywords: [BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords]) {
            self.keywords = keywords
        }
    }
}

extension BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter.States {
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

extension BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter.State {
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

extension BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("keywordIds")
        public var keywordIds: [String]?
        @Named("adGroupIds")
        public var adGroupIds: [String]?
        @Named("campaignIds")
        public var campaignIds: [String]?
        public var states: [BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter.States]?
        public var state: BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter.State?

        public init(
            keywordIds: [String]? = nil,
            adGroupIds: [String]? = nil,
            campaignIds: [String]? = nil,
            states: [BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter.States]? = nil,
            state: BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter.State? = nil
        ) {
            self.keywordIds = keywordIds
            self.adGroupIds = adGroupIds
            self.campaignIds = campaignIds
            self.states = states
            self.state = state
        }
    }
}

extension BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords.MatchType {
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

extension BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords.State {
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

extension BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case phrase
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keywords: Hashable, Sendable, JSON.Coded {
        @Named("keywordId")
        public var keywordId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        public var bid: Bol.Advertising.Bid
        @Named("matchType")
        public var matchType: BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords.MatchType
        public var state: BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords.State
        public var constraints: [String]
        @Named("keywordText")
        public var keywordText: String

        public init(
            keywordId: String,
            adGroupId: String,
            campaignId: String,
            bid: Bol.Advertising.Bid,
            matchType: BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords.MatchType,
            state: BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords.State,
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
