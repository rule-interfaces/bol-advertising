public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdGroups: AdGroups.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.AdGroups.List { get }
            func create(_ request: BolAdvertisingContracts.API.AdGroups.Request.Create) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AdGroups.Reply.Create
            func update(_ request: BolAdvertisingContracts.API.AdGroups.Request.Update) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AdGroups.Reply.Update
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups: HTTP.Interface {}

extension BolAdvertisingContracts.API.AdGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/ad-groups"
        HTTP.Body.json(BolAdvertisingContracts.API.AdGroups.Request.Create.self)
    }
}

extension BolAdvertisingContracts.API.AdGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "advertiser/sponsored-products/campaign-management/ad-groups"
        HTTP.Body.json(BolAdvertisingContracts.API.AdGroups.Request.Update.self)
    }
}

extension BolAdvertisingContracts.API.AdGroups {
    public enum Request {}
}

extension BolAdvertisingContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups]

        public init(adGroups: [BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups]) {
            self.adGroups = adGroups
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: [BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups]

        public init(adGroups: [BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups]) {
            self.adGroups = adGroups
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.AdGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: BolAdvertisingContracts.API.AdGroups.Reply.Create.AdGroups

        public init(adGroups: BolAdvertisingContracts.API.AdGroups.Reply.Create.AdGroups) {
            self.adGroups = adGroups
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("adGroups")
        public var adGroups: BolAdvertisingContracts.API.AdGroups.Reply.Update.AdGroups

        public init(adGroups: BolAdvertisingContracts.API.AdGroups.Reply.Update.AdGroups) {
            self.adGroups = adGroups
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups.TargetPages {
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

extension BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups {
    public enum TargetPages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case search
        case product
        case category
        case other(String)
    }
}

extension BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.AdGroups.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroups: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("campaignId")
        public var campaignId: String
        public var state: BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups.State
        @Named("targetPages")
        public var targetPages: [BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups.TargetPages]?

        public init(
            name: String,
            campaignId: String,
            state: BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups.State,
            targetPages: [BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups.TargetPages]? = nil
        ) {
            self.name = name
            self.campaignId = campaignId
            self.state = state
            self.targetPages = targetPages
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroups: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.AdGroupSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.AdGroupSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups.TargetPages {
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

extension BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups.State {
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

extension BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups {
    public enum TargetPages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case search
        case product
        case category
        case other(String)
    }
}

extension BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.AdGroups.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroups: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        public var name: String
        public var state: BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups.State
        @Named("targetPages")
        public var targetPages: [BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups.TargetPages]?

        public init(
            adGroupId: String,
            name: String,
            state: BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups.State,
            targetPages: [BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups.TargetPages]? = nil
        ) {
            self.adGroupId = adGroupId
            self.name = name
            self.state = state
            self.targetPages = targetPages
        }
    }
}

extension BolAdvertisingContracts.API.AdGroups.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroups: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.AdGroupSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.AdGroupSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}
