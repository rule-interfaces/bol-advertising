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
    public struct Pdps: Pdps.Interface, Sendable {
        public protocol Interface {
            func get(_ request: BolAdvertisingContracts.API.Insights.Pdps.Request.Get) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Insights.Pdps.Reply.Get
        }
    }
}

extension BolAdvertisingContracts.API.Insights.Pdps: HTTP.Interface {}

extension BolAdvertisingContracts.API.Insights.Pdps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/insights/pdps"
        HTTP.Body.json(BolAdvertisingContracts.API.Insights.Pdps.Request.Get.self)
    }
}

extension BolAdvertisingContracts.API.Insights.Pdps {
    public enum Request {}
}

extension BolAdvertisingContracts.API.Insights.Pdps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("categoryIds")
        public var categoryIds: [String]

        public init(categoryIds: [String]) {
            self.categoryIds = categoryIds
        }
    }
}

extension BolAdvertisingContracts.API.Insights.Pdps {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Insights.Pdps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("pdpInsights")
        public var pdpInsights: [BolAdvertisingContracts.API.Insights.Pdps.Reply.Get.PdpInsights]?

        public init(pdpInsights: [BolAdvertisingContracts.API.Insights.Pdps.Reply.Get.PdpInsights]? = nil) {
            self.pdpInsights = pdpInsights
        }
    }
}

extension BolAdvertisingContracts.API.Insights.Pdps.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PdpInsights: Hashable, Sendable, JSON.Coded {
        @Named("categoryId")
        public var categoryId: String?
        @Named("averageWinningBid")
        public var averageWinningBid: Double?

        public init(categoryId: String? = nil, averageWinningBid: Double? = nil) {
            self.categoryId = categoryId
            self.averageWinningBid = averageWinningBid
        }
    }
}
