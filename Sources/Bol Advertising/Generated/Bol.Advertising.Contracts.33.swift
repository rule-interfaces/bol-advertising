public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchTerms: SearchTerms.Interface, Sendable {
        public protocol Interface {
            func get(_ request: BolAdvertisingContracts.API.Insights.SearchTerms.Request.Get) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Insights.SearchTerms.Reply.Get
        }
    }
}

extension BolAdvertisingContracts.API.Insights.SearchTerms: HTTP.Interface {}

extension BolAdvertisingContracts.API.Insights.SearchTerms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/insights/search-terms"
        HTTP.Body.json(BolAdvertisingContracts.API.Insights.SearchTerms.Request.Get.self)
    }
}

extension BolAdvertisingContracts.API.Insights.SearchTerms {
    public enum Request {}
}

extension BolAdvertisingContracts.API.Insights.SearchTerms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("searchTerms")
        public var searchTerms: [String]

        public init(searchTerms: [String]) {
            self.searchTerms = searchTerms
        }
    }
}

extension BolAdvertisingContracts.API.Insights.SearchTerms {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Insights.SearchTerms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("searchTermInsights")
        public var searchTermInsights: [BolAdvertisingContracts.API.Insights.SearchTerms.Reply.Get.SearchTermInsights]?

        public init(searchTermInsights: [BolAdvertisingContracts.API.Insights.SearchTerms.Reply.Get.SearchTermInsights]? = nil) {
            self.searchTermInsights = searchTermInsights
        }
    }
}

extension BolAdvertisingContracts.API.Insights.SearchTerms.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTermInsights: Hashable, Sendable, JSON.Coded {
        @Named("searchTerm")
        public var searchTerm: String?
        @Named("averageWinningBid")
        public var averageWinningBid: Double?

        public init(searchTerm: String? = nil, averageWinningBid: Double? = nil) {
            self.searchTerm = searchTerm
            self.averageWinningBid = averageWinningBid
        }
    }
}
