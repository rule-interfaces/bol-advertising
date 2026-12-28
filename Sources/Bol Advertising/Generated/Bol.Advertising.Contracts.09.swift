public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API.NegativeKeywords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.NegativeKeywords.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/negative-keywords/list"
        HTTP.Body.json(BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.NegativeKeywords.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("negativeKeywords")
        public var negativeKeywords: [BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction.NegativeKeywords]

        public init(negativeKeywords: [BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction.NegativeKeywords]) {
            self.negativeKeywords = negativeKeywords
        }
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("negativeKeywordIds")
        public var negativeKeywordIds: [String]?
        @Named("adGroupIds")
        public var adGroupIds: [String]?
        @Named("campaignIds")
        public var campaignIds: [String]?

        public init(negativeKeywordIds: [String]? = nil, adGroupIds: [String]? = nil, campaignIds: [String]? = nil) {
            self.negativeKeywordIds = negativeKeywordIds
            self.adGroupIds = adGroupIds
            self.campaignIds = campaignIds
        }
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction.NegativeKeywords.MatchType {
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

extension BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction.NegativeKeywords {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case phrase
        case other(String)
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeKeywords: Hashable, Sendable, JSON.Coded {
        @Named("negativeKeywordId")
        public var negativeKeywordId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        @Named("matchType")
        public var matchType: BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction.NegativeKeywords.MatchType
        @Named("keywordText")
        public var keywordText: String

        public init(
            negativeKeywordId: String,
            adGroupId: String,
            campaignId: String,
            matchType: BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction.NegativeKeywords.MatchType,
            keywordText: String
        ) {
            self.negativeKeywordId = negativeKeywordId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.matchType = matchType
            self.keywordText = keywordText
        }
    }
}
