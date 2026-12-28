public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API.NegativeTargetCategories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeTargetCategories.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.NegativeTargetCategories.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/negative-target-categories/list"
        HTTP.Body.json(BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("negativeTargetCategories")
        public var negativeTargetCategories: [BolAdvertisingContracts.API.NegativeTargetCategories.List.Reply.CallAsFunction.NegativeTargetCategories]

        public init(negativeTargetCategories: [BolAdvertisingContracts.API.NegativeTargetCategories.List.Reply.CallAsFunction.NegativeTargetCategories]) {
            self.negativeTargetCategories = negativeTargetCategories
        }
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("negativeTargetCategoryIds")
        public var negativeTargetCategoryIds: [String]?
        @Named("adGroupIds")
        public var adGroupIds: [String]?
        @Named("campaignIds")
        public var campaignIds: [String]?

        public init(negativeTargetCategoryIds: [String]? = nil, adGroupIds: [String]? = nil, campaignIds: [String]? = nil) {
            self.negativeTargetCategoryIds = negativeTargetCategoryIds
            self.adGroupIds = adGroupIds
            self.campaignIds = campaignIds
        }
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeTargetCategories: Hashable, Sendable, JSON.Coded {
        @Named("negativeTargetCategoryId")
        public var negativeTargetCategoryId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        @Named("categoryId")
        public var categoryId: String

        public init(negativeTargetCategoryId: String, adGroupId: String, campaignId: String, categoryId: String) {
            self.negativeTargetCategoryId = negativeTargetCategoryId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.categoryId = categoryId
        }
    }
}
