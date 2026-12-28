public import Bol_Advertising_Types
public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ads: Ads.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.Ads.List { get }
            func create(_ request: BolAdvertisingContracts.API.Ads.Request.Create) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Ads.Reply.Create
            func update(_ request: BolAdvertisingContracts.API.Ads.Request.Update) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Ads.Reply.Update
        }
    }
}

extension BolAdvertisingContracts.API.Ads: HTTP.Interface {}

extension BolAdvertisingContracts.API.Ads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/ads"
        HTTP.Body.json(BolAdvertisingContracts.API.Ads.Request.Create.self)
    }
}

extension BolAdvertisingContracts.API.Ads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "advertiser/sponsored-products/campaign-management/ads"
        HTTP.Body.json(BolAdvertisingContracts.API.Ads.Request.Update.self)
    }
}

extension BolAdvertisingContracts.API.Ads {
    public enum Request {}
}

extension BolAdvertisingContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ads: [BolAdvertisingContracts.API.Ads.Request.Create.Ads]

        public init(ads: [BolAdvertisingContracts.API.Ads.Request.Create.Ads]) {
            self.ads = ads
        }
    }
}

extension BolAdvertisingContracts.API.Ads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ads: [BolAdvertisingContracts.API.Ads.Request.Update.Ads]

        public init(ads: [BolAdvertisingContracts.API.Ads.Request.Update.Ads]) {
            self.ads = ads
        }
    }
}

extension BolAdvertisingContracts.API.Ads {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Ads.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ads: BolAdvertisingContracts.API.Ads.Reply.Create.Ads

        public init(ads: BolAdvertisingContracts.API.Ads.Reply.Create.Ads) {
            self.ads = ads
        }
    }
}

extension BolAdvertisingContracts.API.Ads.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ads: BolAdvertisingContracts.API.Ads.Reply.Update.Ads

        public init(ads: BolAdvertisingContracts.API.Ads.Reply.Update.Ads) {
            self.ads = ads
        }
    }
}

extension BolAdvertisingContracts.API.Ads.Request.Create.Ads.State {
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

extension BolAdvertisingContracts.API.Ads.Request.Create.Ads {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Ads.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ads: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        public var state: BolAdvertisingContracts.API.Ads.Request.Create.Ads.State

        public init(adGroupId: String, ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>, state: BolAdvertisingContracts.API.Ads.Request.Create.Ads.State) {
            self.adGroupId = adGroupId
            self.ean = ean
            self.state = state
        }
    }
}

extension BolAdvertisingContracts.API.Ads.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ads: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.AdSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.AdSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}

extension BolAdvertisingContracts.API.Ads.Request.Update.Ads.State {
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

extension BolAdvertisingContracts.API.Ads.Request.Update.Ads {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Ads.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ads: Hashable, Sendable, JSON.Coded {
        @Named("adId")
        public var adId: String
        public var state: BolAdvertisingContracts.API.Ads.Request.Update.Ads.State

        public init(adId: String, state: BolAdvertisingContracts.API.Ads.Request.Update.Ads.State) {
            self.adId = adId
            self.state = state
        }
    }
}

extension BolAdvertisingContracts.API.Ads.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ads: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.AdSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.AdSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}
