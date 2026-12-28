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
    public struct NegativeTargetCategories: NegativeTargetCategories.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.NegativeTargetCategories.List { get }
            func create(
                _ request: BolAdvertisingContracts.API.NegativeTargetCategories.Request.Create
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Create
            func delete(
                _ request: BolAdvertisingContracts.API.NegativeTargetCategories.Request.Delete
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Delete
        }
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories: HTTP.Interface {}

extension BolAdvertisingContracts.API.NegativeTargetCategories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/negative-target-categories"
        HTTP.Body.json(BolAdvertisingContracts.API.NegativeTargetCategories.Request.Create.self)
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "advertiser/sponsored-products/campaign-management/negative-target-categories"
        HTTP.Body.json(BolAdvertisingContracts.API.NegativeTargetCategories.Request.Delete.self)
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories {
    public enum Request {}
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("negativeTargetCategories")
        public var negativeTargetCategories: [Bol.Advertising.CreateNegativeTargetCategorySchema]

        public init(negativeTargetCategories: [Bol.Advertising.CreateNegativeTargetCategorySchema]) {
            self.negativeTargetCategories = negativeTargetCategories
        }
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("negativeTargetCategoryIds")
        public var negativeTargetCategoryIds: [String]

        public init(negativeTargetCategoryIds: [String]) {
            self.negativeTargetCategoryIds = negativeTargetCategoryIds
        }
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("negativeTargetCategories")
        public var negativeTargetCategories: BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Create.NegativeTargetCategories

        public init(negativeTargetCategories: BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Create.NegativeTargetCategories) {
            self.negativeTargetCategories = negativeTargetCategories
        }
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("negativeTargetCategories")
        public var negativeTargetCategories: BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Delete.NegativeTargetCategories

        public init(negativeTargetCategories: BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Delete.NegativeTargetCategories) {
            self.negativeTargetCategories = negativeTargetCategories
        }
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeTargetCategories: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.NegativeTargetCategorySuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.NegativeTargetCategorySuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}

extension BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeTargetCategories: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.NegativeTargetCategorySuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.NegativeTargetCategorySuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}
