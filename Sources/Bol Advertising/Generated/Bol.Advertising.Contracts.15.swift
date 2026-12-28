public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API.TargetProducts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.TargetProducts.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/target-products/list"
        HTTP.Body.json(BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.TargetProducts.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.TargetProducts.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.TargetProducts.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("targetProducts")
        public var targetProducts: [BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction.TargetProducts]

        public init(targetProducts: [BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction.TargetProducts]) {
            self.targetProducts = targetProducts
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction.Filter.States {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "PAUSED": .paused
            case "ARCHIVED": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .archived: "ARCHIVED"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction.Filter {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case archived
        case other(String)
    }
}

extension BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("targetProductIds")
        public var targetProductIds: [String]?
        @Named("adGroupIds")
        public var adGroupIds: [String]?
        @Named("campaignIds")
        public var campaignIds: [String]?
        public var states: [BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction.Filter.States]?

        public init(
            targetProductIds: [String]? = nil,
            adGroupIds: [String]? = nil,
            campaignIds: [String]? = nil,
            states: [BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction.Filter.States]? = nil
        ) {
            self.targetProductIds = targetProductIds
            self.adGroupIds = adGroupIds
            self.campaignIds = campaignIds
            self.states = states
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction.TargetProducts.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "PAUSED": .paused
            case "ARCHIVED": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .archived: "ARCHIVED"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction.TargetProducts {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case archived
        case other(String)
    }
}

extension BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetProducts: Hashable, Sendable, JSON.Coded {
        @Named("targetProductId")
        public var targetProductId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        public var state: BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction.TargetProducts.State
        public var bid: Bol.Advertising.Bid

        public init(
            targetProductId: String,
            adGroupId: String,
            campaignId: String,
            state: BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction.TargetProducts.State,
            bid: Bol.Advertising.Bid
        ) {
            self.targetProductId = targetProductId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.state = state
            self.bid = bid
        }
    }
}
