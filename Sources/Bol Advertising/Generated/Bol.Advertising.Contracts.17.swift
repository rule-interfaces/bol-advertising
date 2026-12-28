public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API.Expressions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.Expressions.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.Expressions.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/expressions/list"
        HTTP.Body.json(BolAdvertisingContracts.API.Expressions.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.Expressions.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.Expressions.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.Expressions.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.Expressions.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Expressions.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var expressions: [BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction.Expressions]

        public init(expressions: [BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction.Expressions]) {
            self.expressions = expressions
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("targetProductIds")
        public var targetProductIds: [String]?
        @Named("expressionIds")
        public var expressionIds: [String]?
        @Named("adGroupIds")
        public var adGroupIds: [String]?
        @Named("campaignIds")
        public var campaignIds: [String]?

        public init(targetProductIds: [String]? = nil, expressionIds: [String]? = nil, adGroupIds: [String]? = nil, campaignIds: [String]? = nil) {
            self.targetProductIds = targetProductIds
            self.expressionIds = expressionIds
            self.adGroupIds = adGroupIds
            self.campaignIds = campaignIds
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction.Expressions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EAN_RELATION": .eanRelation
            case "TARGET_CATEGORY": .targetCategory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eanRelation: "EAN_RELATION"
        case .targetCategory: "TARGET_CATEGORY"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction.Expressions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eanRelation
        case targetCategory
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expressions: Hashable, Sendable, JSON.Coded {
        @Named("expressionId")
        public var expressionId: String
        @Named("targetProductId")
        public var targetProductId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        public var type: BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction.Expressions.TypeValue
        public var value: String

        public init(
            expressionId: String,
            targetProductId: String,
            adGroupId: String,
            campaignId: String,
            type: BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction.Expressions.TypeValue,
            value: String
        ) {
            self.expressionId = expressionId
            self.targetProductId = targetProductId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.type = type
            self.value = value
        }
    }
}
