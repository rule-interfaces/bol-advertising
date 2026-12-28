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
    public struct Keywords: Keywords.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.Keywords.List { get }
            func create(_ request: BolAdvertisingContracts.API.Keywords.Request.Create) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Keywords.Reply.Create
            func update(_ request: BolAdvertisingContracts.API.Keywords.Request.Update) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Keywords.Reply.Update
        }
    }
}

extension BolAdvertisingContracts.API.Keywords: HTTP.Interface {}

extension BolAdvertisingContracts.API.Keywords.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/keywords"
        HTTP.Body.json(BolAdvertisingContracts.API.Keywords.Request.Create.self)
    }
}

extension BolAdvertisingContracts.API.Keywords.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "advertiser/sponsored-products/campaign-management/keywords"
        HTTP.Body.json(BolAdvertisingContracts.API.Keywords.Request.Update.self)
    }
}

extension BolAdvertisingContracts.API.Keywords {
    public enum Request {}
}

extension BolAdvertisingContracts.API.Keywords.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var keywords: [Bol.Advertising.CreateKeywordSchema]

        public init(keywords: [Bol.Advertising.CreateKeywordSchema]) {
            self.keywords = keywords
        }
    }
}

extension BolAdvertisingContracts.API.Keywords.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var keywords: [BolAdvertisingContracts.API.Keywords.Request.Update.Keywords]

        public init(keywords: [BolAdvertisingContracts.API.Keywords.Request.Update.Keywords]) {
            self.keywords = keywords
        }
    }
}

extension BolAdvertisingContracts.API.Keywords {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Keywords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var keywords: BolAdvertisingContracts.API.Keywords.Reply.Create.Keywords

        public init(keywords: BolAdvertisingContracts.API.Keywords.Reply.Create.Keywords) {
            self.keywords = keywords
        }
    }
}

extension BolAdvertisingContracts.API.Keywords.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var keywords: BolAdvertisingContracts.API.Keywords.Reply.Update.Keywords

        public init(keywords: BolAdvertisingContracts.API.Keywords.Reply.Update.Keywords) {
            self.keywords = keywords
        }
    }
}

extension BolAdvertisingContracts.API.Keywords.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keywords: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.KeywordSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.KeywordSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}

extension BolAdvertisingContracts.API.Keywords.Request.Update.Keywords.State {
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

extension BolAdvertisingContracts.API.Keywords.Request.Update.Keywords {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Keywords.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keywords: Hashable, Sendable, JSON.Coded {
        @Named("keywordId")
        public var keywordId: String
        public var bid: Bol.Advertising.Bid
        public var state: BolAdvertisingContracts.API.Keywords.Request.Update.Keywords.State
        @Named("keywordText")
        public var keywordText: String

        public init(keywordId: String, bid: Bol.Advertising.Bid, state: BolAdvertisingContracts.API.Keywords.Request.Update.Keywords.State, keywordText: String) {
            self.keywordId = keywordId
            self.bid = bid
            self.state = state
            self.keywordText = keywordText
        }
    }
}

extension BolAdvertisingContracts.API.Keywords.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keywords: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.KeywordSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.KeywordSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}
