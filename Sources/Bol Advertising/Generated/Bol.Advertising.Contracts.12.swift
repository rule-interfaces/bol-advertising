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
    public struct TargetCategories: TargetCategories.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.TargetCategories.List { get }
            func create(_ request: BolAdvertisingContracts.API.TargetCategories.Request.Create) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetCategories.Reply.Create
            func update(_ request: BolAdvertisingContracts.API.TargetCategories.Request.Update) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetCategories.Reply.Update
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories: HTTP.Interface {}

extension BolAdvertisingContracts.API.TargetCategories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/target-categories"
        HTTP.Body.json(BolAdvertisingContracts.API.TargetCategories.Request.Create.self)
    }
}

extension BolAdvertisingContracts.API.TargetCategories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "advertiser/sponsored-products/campaign-management/target-categories"
        HTTP.Body.json(BolAdvertisingContracts.API.TargetCategories.Request.Update.self)
    }
}

extension BolAdvertisingContracts.API.TargetCategories {
    public enum Request {}
}

extension BolAdvertisingContracts.API.TargetCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("targetCategories")
        public var targetCategories: [Bol.Advertising.CreateTargetCategorySchema]

        public init(targetCategories: [Bol.Advertising.CreateTargetCategorySchema]) {
            self.targetCategories = targetCategories
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("targetCategories")
        public var targetCategories: [BolAdvertisingContracts.API.TargetCategories.Request.Update.TargetCategories]

        public init(targetCategories: [BolAdvertisingContracts.API.TargetCategories.Request.Update.TargetCategories]) {
            self.targetCategories = targetCategories
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.TargetCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("targetCategories")
        public var targetCategories: BolAdvertisingContracts.API.TargetCategories.Reply.Create.TargetCategories

        public init(targetCategories: BolAdvertisingContracts.API.TargetCategories.Reply.Create.TargetCategories) {
            self.targetCategories = targetCategories
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("targetCategories")
        public var targetCategories: BolAdvertisingContracts.API.TargetCategories.Reply.Update.TargetCategories

        public init(targetCategories: BolAdvertisingContracts.API.TargetCategories.Reply.Update.TargetCategories) {
            self.targetCategories = targetCategories
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetCategories: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.TargetCategorySuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.TargetCategorySuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories.Request.Update.TargetCategories.State {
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

extension BolAdvertisingContracts.API.TargetCategories.Request.Update.TargetCategories {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.TargetCategories.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetCategories: Hashable, Sendable, JSON.Coded {
        @Named("targetCategoryId")
        public var targetCategoryId: String
        public var bid: Bol.Advertising.Bid
        public var state: BolAdvertisingContracts.API.TargetCategories.Request.Update.TargetCategories.State
        @Named("categoryId")
        public var categoryId: String

        public init(targetCategoryId: String, bid: Bol.Advertising.Bid, state: BolAdvertisingContracts.API.TargetCategories.Request.Update.TargetCategories.State, categoryId: String) {
            self.targetCategoryId = targetCategoryId
            self.bid = bid
            self.state = state
            self.categoryId = categoryId
        }
    }
}

extension BolAdvertisingContracts.API.TargetCategories.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetCategories: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.TargetCategorySuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.TargetCategorySuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}
