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
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func get(_ request: BolAdvertisingContracts.API.Insights.Categories.Request.Get) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Insights.Categories.Reply.Get
        }
    }
}

extension BolAdvertisingContracts.API.Insights.Categories: HTTP.Interface {}

extension BolAdvertisingContracts.API.Insights.Categories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/insights/categories"
        HTTP.Body.json(BolAdvertisingContracts.API.Insights.Categories.Request.Get.self)
    }
}

extension BolAdvertisingContracts.API.Insights.Categories {
    public enum Request {}
}

extension BolAdvertisingContracts.API.Insights.Categories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("categoryIds")
        public var categoryIds: [String]

        public init(categoryIds: [String]) {
            self.categoryIds = categoryIds
        }
    }
}

extension BolAdvertisingContracts.API.Insights.Categories {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Insights.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("categoryInsights")
        public var categoryInsights: [BolAdvertisingContracts.API.Insights.Categories.Reply.Get.CategoryInsights]?

        public init(categoryInsights: [BolAdvertisingContracts.API.Insights.Categories.Reply.Get.CategoryInsights]? = nil) {
            self.categoryInsights = categoryInsights
        }
    }
}

extension BolAdvertisingContracts.API.Insights.Categories.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryInsights: Hashable, Sendable, JSON.Coded {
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
