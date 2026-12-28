public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API.AdGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.AdGroups.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/ad-groups/list"
        HTTP.Body.json(BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.AdGroups.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.AdGroups.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.AdGroups.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups]

        public init(adGroups: [BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups]) {
            self.adGroups = adGroups
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction.Filter.States {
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

extension BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction.Filter {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("adGroupIds")
        public var adGroupIds: [String]?
        @Named("campaignIds")
        public var campaignIds: [String]?
        public var states: [BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction.Filter.States]?

        public init(adGroupIds: [String]? = nil, campaignIds: [String]? = nil, states: [BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction.Filter.States]? = nil) {
            self.adGroupIds = adGroupIds
            self.campaignIds = campaignIds
            self.states = states
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups.TargetPages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEARCH": .search
            case "PRODUCT": .product
            case "CATEGORY": .category
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .search: "SEARCH"
        case .product: "PRODUCT"
        case .category: "CATEGORY"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups.State {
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

extension BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups {
    public enum TargetPages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case search
        case product
        case category
        case other(String)
    }
}

extension BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroups: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        public var name: String
        public var state: BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups.State
        @Named("targetPages")
        public var targetPages: [BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups.TargetPages]?

        public init(
            adGroupId: String,
            campaignId: String,
            name: String,
            state: BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups.State,
            targetPages: [BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups.TargetPages]? = nil
        ) {
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.name = name
            self.state = state
            self.targetPages = targetPages
        }
    }
}
