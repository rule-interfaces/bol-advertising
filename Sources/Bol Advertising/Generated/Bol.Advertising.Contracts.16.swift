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
    public struct TargetProducts: TargetProducts.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.TargetProducts.List { get }
            func create(_ request: BolAdvertisingContracts.API.TargetProducts.Request.Create) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetProducts.Reply.Create
            func update(_ request: BolAdvertisingContracts.API.TargetProducts.Request.Update) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetProducts.Reply.Update
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts: HTTP.Interface {}

extension BolAdvertisingContracts.API.TargetProducts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/target-products"
        HTTP.Body.json(BolAdvertisingContracts.API.TargetProducts.Request.Create.self)
    }
}

extension BolAdvertisingContracts.API.TargetProducts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "advertiser/sponsored-products/campaign-management/target-products"
        HTTP.Body.json(BolAdvertisingContracts.API.TargetProducts.Request.Update.self)
    }
}

extension BolAdvertisingContracts.API.TargetProducts {
    public enum Request {}
}

extension BolAdvertisingContracts.API.TargetProducts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("targetProducts")
        public var targetProducts: [BolAdvertisingContracts.API.TargetProducts.Request.Create.TargetProducts]

        public init(targetProducts: [BolAdvertisingContracts.API.TargetProducts.Request.Create.TargetProducts]) {
            self.targetProducts = targetProducts
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("targetProducts")
        public var targetProducts: [BolAdvertisingContracts.API.TargetProducts.Request.Update.TargetProducts]

        public init(targetProducts: [BolAdvertisingContracts.API.TargetProducts.Request.Update.TargetProducts]) {
            self.targetProducts = targetProducts
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.TargetProducts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("targetProducts")
        public var targetProducts: BolAdvertisingContracts.API.TargetProducts.Reply.Create.TargetProducts

        public init(targetProducts: BolAdvertisingContracts.API.TargetProducts.Reply.Create.TargetProducts) {
            self.targetProducts = targetProducts
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("targetProducts")
        public var targetProducts: BolAdvertisingContracts.API.TargetProducts.Reply.Update.TargetProducts

        public init(targetProducts: BolAdvertisingContracts.API.TargetProducts.Reply.Update.TargetProducts) {
            self.targetProducts = targetProducts
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.Request.Create.TargetProducts.State {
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

extension BolAdvertisingContracts.API.TargetProducts.Request.Create.TargetProducts {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.TargetProducts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetProducts: Hashable, Sendable, JSON.Coded {
        public var bid: Bol.Advertising.Bid
        @Named("adGroupId")
        public var adGroupId: String
        public var state: BolAdvertisingContracts.API.TargetProducts.Request.Create.TargetProducts.State

        public init(bid: Bol.Advertising.Bid, adGroupId: String, state: BolAdvertisingContracts.API.TargetProducts.Request.Create.TargetProducts.State) {
            self.bid = bid
            self.adGroupId = adGroupId
            self.state = state
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetProducts: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.TargetProductSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.TargetProductSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.Request.Update.TargetProducts.State {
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

extension BolAdvertisingContracts.API.TargetProducts.Request.Update.TargetProducts {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case archived
        case other(String)
    }
}

extension BolAdvertisingContracts.API.TargetProducts.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetProducts: Hashable, Sendable, JSON.Coded {
        @Named("targetProductId")
        public var targetProductId: String
        public var state: BolAdvertisingContracts.API.TargetProducts.Request.Update.TargetProducts.State
        public var bid: Bol.Advertising.Bid
        @Named("adGroupId")
        public var adGroupId: String

        public init(targetProductId: String, state: BolAdvertisingContracts.API.TargetProducts.Request.Update.TargetProducts.State, bid: Bol.Advertising.Bid, adGroupId: String) {
            self.targetProductId = targetProductId
            self.state = state
            self.bid = bid
            self.adGroupId = adGroupId
        }
    }
}

extension BolAdvertisingContracts.API.TargetProducts.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetProducts: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.TargetProductSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.TargetProductSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}
