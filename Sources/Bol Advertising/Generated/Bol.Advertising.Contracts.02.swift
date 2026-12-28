public import Bol_Advertising_Types
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension BolAdvertisingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.Campaigns.List { get }
            func create(_ request: BolAdvertisingContracts.API.Campaigns.Request.Create) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Campaigns.Reply.Create
            func update(_ request: BolAdvertisingContracts.API.Campaigns.Request.Update) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Campaigns.Reply.Update
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns: HTTP.Interface {}

extension BolAdvertisingContracts.API.Campaigns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/campaigns"
        HTTP.Body.json(BolAdvertisingContracts.API.Campaigns.Request.Create.self)
    }
}

extension BolAdvertisingContracts.API.Campaigns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "advertiser/sponsored-products/campaign-management/campaigns"
        HTTP.Body.json(BolAdvertisingContracts.API.Campaigns.Request.Update.self)
    }
}

extension BolAdvertisingContracts.API.Campaigns {
    public enum Request {}
}

extension BolAdvertisingContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var campaigns: [BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns]

        public init(campaigns: [BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns]) {
            self.campaigns = campaigns
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var campaigns: [BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns]

        public init(campaigns: [BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns]) {
            self.campaigns = campaigns
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Campaigns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var campaigns: BolAdvertisingContracts.API.Campaigns.Reply.Create.Campaigns

        public init(campaigns: BolAdvertisingContracts.API.Campaigns.Reply.Create.Campaigns) {
            self.campaigns = campaigns
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var campaigns: BolAdvertisingContracts.API.Campaigns.Reply.Update.Campaigns

        public init(campaigns: BolAdvertisingContracts.API.Campaigns.Reply.Update.Campaigns) {
            self.campaigns = campaigns
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.DailyBudget.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.DailyBudget {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TotalBudget.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TotalBudget {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TargetCountries {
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

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TargetChannels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DESKTOP": .desktop
            case "MOBILE": .mobile
            case "TABLET": .tablet
            case "APP": .app
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .desktop: "DESKTOP"
        case .mobile: "MOBILE"
        case .tablet: "TABLET"
        case .app: "APP"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.CampaignType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.State {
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

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyBudget: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.DailyBudget.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.DailyBudget.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalBudget: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TotalBudget.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TotalBudget.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns {
    public enum TargetCountries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns {
    public enum TargetChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desktop
        case mobile
        case tablet
        case app
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns {
    public enum CampaignType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaigns: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("targetCountries")
        public var targetCountries: [BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TargetCountries]
        @Named("targetChannels")
        public var targetChannels: [BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TargetChannels]
        @Named("campaignType")
        public var campaignType: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.CampaignType
        public var state: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.State
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dailyBudget")
        public var dailyBudget: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.DailyBudget?
        @Named("totalBudget")
        public var totalBudget: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TotalBudget?
        @Named("acosTargetPercentage")
        public var acosTargetPercentage: Double?

        public init(
            name: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            targetCountries: [BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TargetCountries],
            targetChannels: [BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TargetChannels],
            campaignType: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.CampaignType,
            state: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.State,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dailyBudget: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.DailyBudget? = nil,
            totalBudget: BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TotalBudget? = nil,
            acosTargetPercentage: Double? = nil
        ) {
            self.name = name
            self.startDate = startDate
            self.targetCountries = targetCountries
            self.targetChannels = targetChannels
            self.campaignType = campaignType
            self.state = state
            self.endDate = endDate
            self.dailyBudget = dailyBudget
            self.totalBudget = totalBudget
            self.acosTargetPercentage = acosTargetPercentage
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaigns: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.CampaignSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.CampaignSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.DailyBudget.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.DailyBudget {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TotalBudget.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TotalBudget {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TargetCountries {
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

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TargetChannels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DESKTOP": .desktop
            case "MOBILE": .mobile
            case "TABLET": .tablet
            case "APP": .app
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .desktop: "DESKTOP"
        case .mobile: "MOBILE"
        case .tablet: "TABLET"
        case .app: "APP"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.State {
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

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyBudget: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.DailyBudget.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.DailyBudget.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalBudget: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TotalBudget.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TotalBudget.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns {
    public enum TargetCountries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns {
    public enum TargetChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desktop
        case mobile
        case tablet
        case app
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaigns: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        public var name: String
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("targetCountries")
        public var targetCountries: [BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TargetCountries]
        @Named("targetChannels")
        public var targetChannels: [BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TargetChannels]
        public var state: BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.State
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dailyBudget")
        public var dailyBudget: BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.DailyBudget?
        @Named("totalBudget")
        public var totalBudget: BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TotalBudget?
        @Named("acosTargetPercentage")
        public var acosTargetPercentage: Double?

        public init(
            campaignId: String,
            name: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            targetCountries: [BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TargetCountries],
            targetChannels: [BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TargetChannels],
            state: BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.State,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dailyBudget: BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.DailyBudget? = nil,
            totalBudget: BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TotalBudget? = nil,
            acosTargetPercentage: Double? = nil
        ) {
            self.campaignId = campaignId
            self.name = name
            self.startDate = startDate
            self.targetCountries = targetCountries
            self.targetChannels = targetChannels
            self.state = state
            self.endDate = endDate
            self.dailyBudget = dailyBudget
            self.totalBudget = totalBudget
            self.acosTargetPercentage = acosTargetPercentage
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaigns: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.CampaignSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.CampaignSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}
