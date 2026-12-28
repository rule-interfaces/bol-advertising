public import Bol_Advertising_Types
public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension BolAdvertisingContracts.API.Ads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.Ads.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.Ads.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/ads/list"
        HTTP.Body.json(BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.Ads.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.Ads.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.Ads.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Ads.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var ads: [BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads]

        public init(ads: [BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads]) {
            self.ads = ads
        }
    }
}

extension BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction.Filter.States {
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

extension BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction.Filter {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("adIds")
        public var adIds: [String]?
        @Named("adGroupIds")
        public var adGroupIds: [String]?
        @Named("campaignIds")
        public var campaignIds: [String]?
        public var states: [BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction.Filter.States]?

        public init(
            adIds: [String]? = nil,
            adGroupIds: [String]? = nil,
            campaignIds: [String]? = nil,
            states: [BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction.Filter.States]? = nil
        ) {
            self.adIds = adIds
            self.adGroupIds = adGroupIds
            self.campaignIds = campaignIds
            self.states = states
        }
    }
}

extension BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.State {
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

extension BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKLISTED": .blocklisted
            case "NOT_BEST_OFFER": .notBestOffer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocklisted: "BLOCKLISTED"
        case .notBestOffer: "NOT_BEST_OFFER"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints.Country {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NL": .nl
            case "BE": .be
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nl: "NL"
        case .be: "BE"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocklisted
        case notBestOffer
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints {
    public enum Country: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdConstraints: Hashable, Sendable, JSON.Coded {
        public var reason: BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints.Reason?
        public var country: BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints.Country?
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            reason: BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints.Reason? = nil,
            country: BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints.Country? = nil,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.reason = reason
            self.country = country
            self.creationDateTime = creationDateTime
        }
    }
}

extension BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ads: Hashable, Sendable, JSON.Coded {
        @Named("adId")
        public var adId: String
        @Named("campaignId")
        public var campaignId: String
        @Named("adGroupId")
        public var adGroupId: String
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        public var state: BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.State
        public var constraints: [String]
        @Named("adConstraints")
        public var adConstraints: [BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints]

        public init(
            adId: String,
            campaignId: String,
            adGroupId: String,
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
            state: BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.State,
            constraints: [String],
            adConstraints: [BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints]
        ) {
            self.adId = adId
            self.campaignId = campaignId
            self.adGroupId = adGroupId
            self.ean = ean
            self.state = state
            self.constraints = constraints
            self.adConstraints = adConstraints
        }
    }
}
