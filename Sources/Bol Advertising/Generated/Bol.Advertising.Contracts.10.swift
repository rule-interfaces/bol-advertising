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
    public struct NegativeKeywords: NegativeKeywords.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.NegativeKeywords.List { get }
            func create(_ request: BolAdvertisingContracts.API.NegativeKeywords.Request.Create) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeKeywords.Reply.Create
            func delete(_ request: BolAdvertisingContracts.API.NegativeKeywords.Request.Delete) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeKeywords.Reply.Delete
        }
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords: HTTP.Interface {}

extension BolAdvertisingContracts.API.NegativeKeywords.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/negative-keywords"
        HTTP.Body.json(BolAdvertisingContracts.API.NegativeKeywords.Request.Create.self)
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "advertiser/sponsored-products/campaign-management/negative-keywords"
        HTTP.Body.json(BolAdvertisingContracts.API.NegativeKeywords.Request.Delete.self)
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords {
    public enum Request {}
}

extension BolAdvertisingContracts.API.NegativeKeywords.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("negativeKeywords")
        public var negativeKeywords: [Bol.Advertising.CreateNegativeKeywordSchema]

        public init(negativeKeywords: [Bol.Advertising.CreateNegativeKeywordSchema]) {
            self.negativeKeywords = negativeKeywords
        }
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("negativeKeywordIds")
        public var negativeKeywordIds: [String]

        public init(negativeKeywordIds: [String]) {
            self.negativeKeywordIds = negativeKeywordIds
        }
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.NegativeKeywords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("negativeKeywords")
        public var negativeKeywords: BolAdvertisingContracts.API.NegativeKeywords.Reply.Create.NegativeKeywords

        public init(negativeKeywords: BolAdvertisingContracts.API.NegativeKeywords.Reply.Create.NegativeKeywords) {
            self.negativeKeywords = negativeKeywords
        }
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("negativeKeywords")
        public var negativeKeywords: BolAdvertisingContracts.API.NegativeKeywords.Reply.Delete.NegativeKeywords

        public init(negativeKeywords: BolAdvertisingContracts.API.NegativeKeywords.Reply.Delete.NegativeKeywords) {
            self.negativeKeywords = negativeKeywords
        }
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeKeywords: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.NegativeKeywordSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.NegativeKeywordSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}

extension BolAdvertisingContracts.API.NegativeKeywords.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeKeywords: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.NegativeKeywordSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.NegativeKeywordSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}
