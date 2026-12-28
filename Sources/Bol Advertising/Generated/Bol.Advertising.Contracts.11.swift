public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API.TargetCategories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.TargetCategories.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/target-categories/list"
        HTTP.Body.json(BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.TargetCategories.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.TargetCategories.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.TargetCategories.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("targetCategories")
        public var targetCategories: [BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction.TargetCategories]

        public init(targetCategories: [BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction.TargetCategories]) {
            self.targetCategories = targetCategories
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction.Filter.States {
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

extension BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction.Filter {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("targetCategoryIds")
        public var targetCategoryIds: [String]?
        @Named("adGroupIds")
        public var adGroupIds: [String]?
        @Named("campaignIds")
        public var campaignIds: [String]?
        public var states: [BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction.Filter.States]?

        public init(
            targetCategoryIds: [String]? = nil,
            adGroupIds: [String]? = nil,
            campaignIds: [String]? = nil,
            states: [BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction.Filter.States]? = nil
        ) {
            self.targetCategoryIds = targetCategoryIds
            self.adGroupIds = adGroupIds
            self.campaignIds = campaignIds
            self.states = states
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction.TargetCategories.State {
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

extension BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction.TargetCategories {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetCategories: Hashable, Sendable, JSON.Coded {
        @Named("targetCategoryId")
        public var targetCategoryId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        public var bid: Bol.Advertising.Bid
        public var state: BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction.TargetCategories.State
        public var constraints: [String]
        @Named("categoryId")
        public var categoryId: String

        public init(
            targetCategoryId: String,
            adGroupId: String,
            campaignId: String,
            bid: Bol.Advertising.Bid,
            state: BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction.TargetCategories.State,
            constraints: [String],
            categoryId: String
        ) {
            self.targetCategoryId = targetCategoryId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.bid = bid
            self.state = state
            self.constraints = constraints
            self.categoryId = categoryId
        }
    }
}
