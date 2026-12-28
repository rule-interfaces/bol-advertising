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

extension BolAdvertisingContracts.API.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.Campaigns.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/campaigns/list"
        HTTP.Body.json(BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.Campaigns.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.Campaigns.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var campaigns: [BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns]

        public init(campaigns: [BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns]) {
            self.campaigns = campaigns
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction.Filter.States {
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

extension BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction.Filter {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("campaignIds")
        public var campaignIds: [String]?
        public var states: [BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction.Filter.States]?

        public init(campaignIds: [String]? = nil, states: [BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction.Filter.States]? = nil) {
            self.campaignIds = campaignIds
            self.states = states
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.DailyBudget.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.DailyBudget {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TotalBudget.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TotalBudget {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TargetCountries {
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

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TargetChannels {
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

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignType {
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

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.State {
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

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.Constraints {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OUT_OF_TOTAL_BUDGET": .outOfTotalBudget
            case "OUT_OF_DAILY_BUDGET": .outOfDailyBudget
            case "PENDING_START_DATE": .pendingStartDate
            case "ENDED": .ended
            case "OUT_OF_ACCOUNT_BUDGET": .outOfAccountBudget
            case "NO_ACTIVE_ACCOUNT_BUDGET": .noActiveAccountBudget
            case "PENDING_BUDGET_VALIDATION": .pendingBudgetValidation
            case "ADVERTISER_IS_INACTIVE": .advertiserIsInactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .outOfTotalBudget: "OUT_OF_TOTAL_BUDGET"
        case .outOfDailyBudget: "OUT_OF_DAILY_BUDGET"
        case .pendingStartDate: "PENDING_START_DATE"
        case .ended: "ENDED"
        case .outOfAccountBudget: "OUT_OF_ACCOUNT_BUDGET"
        case .noActiveAccountBudget: "NO_ACTIVE_ACCOUNT_BUDGET"
        case .pendingBudgetValidation: "PENDING_BUDGET_VALIDATION"
        case .advertiserIsInactive: "ADVERTISER_IS_INACTIVE"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignConstraints.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OUT_OF_TOTAL_BUDGET": .outOfTotalBudget
            case "OUT_OF_DAILY_BUDGET": .outOfDailyBudget
            case "PENDING_START_DATE": .pendingStartDate
            case "ENDED": .ended
            case "OUT_OF_ACCOUNT_BUDGET": .outOfAccountBudget
            case "NO_ACTIVE_ACCOUNT_BUDGET": .noActiveAccountBudget
            case "PENDING_BUDGET_VALIDATION": .pendingBudgetValidation
            case "ADVERTISER_IS_INACTIVE": .advertiserIsInactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .outOfTotalBudget: "OUT_OF_TOTAL_BUDGET"
        case .outOfDailyBudget: "OUT_OF_DAILY_BUDGET"
        case .pendingStartDate: "PENDING_START_DATE"
        case .ended: "ENDED"
        case .outOfAccountBudget: "OUT_OF_ACCOUNT_BUDGET"
        case .noActiveAccountBudget: "NO_ACTIVE_ACCOUNT_BUDGET"
        case .pendingBudgetValidation: "PENDING_BUDGET_VALIDATION"
        case .advertiserIsInactive: "ADVERTISER_IS_INACTIVE"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignConstraints {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case outOfTotalBudget
        case outOfDailyBudget
        case pendingStartDate
        case ended
        case outOfAccountBudget
        case noActiveAccountBudget
        case pendingBudgetValidation
        case advertiserIsInactive
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyBudget: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.DailyBudget.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.DailyBudget.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalBudget: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TotalBudget.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TotalBudget.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns {
    public enum TargetCountries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns {
    public enum TargetChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desktop
        case mobile
        case tablet
        case app
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns {
    public enum CampaignType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns {
    public enum Constraints: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case outOfTotalBudget
        case outOfDailyBudget
        case pendingStartDate
        case ended
        case outOfAccountBudget
        case noActiveAccountBudget
        case pendingBudgetValidation
        case advertiserIsInactive
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignConstraints: Hashable, Sendable, JSON.Coded {
        public var reason: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignConstraints.Reason?
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            reason: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignConstraints.Reason? = nil,
            creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.reason = reason
            self.creationDateTime = creationDateTime
        }
    }
}

extension BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Campaigns: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        public var name: String
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("targetCountries")
        public var targetCountries: [BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TargetCountries]
        @Named("targetChannels")
        public var targetChannels: [BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TargetChannels]
        @Named("campaignType")
        public var campaignType: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignType
        public var state: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.State
        public var constraints: [BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.Constraints]
        @Named("campaignConstraints")
        public var campaignConstraints: [BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignConstraints]
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dailyBudget")
        public var dailyBudget: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.DailyBudget?
        @Named("totalBudget")
        public var totalBudget: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TotalBudget?
        @Named("acosTargetPercentage")
        public var acosTargetPercentage: Double?

        public init(
            campaignId: String,
            name: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            targetCountries: [BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TargetCountries],
            targetChannels: [BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TargetChannels],
            campaignType: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignType,
            state: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.State,
            constraints: [BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.Constraints],
            campaignConstraints: [BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignConstraints],
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dailyBudget: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.DailyBudget? = nil,
            totalBudget: BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TotalBudget? = nil,
            acosTargetPercentage: Double? = nil
        ) {
            self.campaignId = campaignId
            self.name = name
            self.startDate = startDate
            self.targetCountries = targetCountries
            self.targetChannels = targetChannels
            self.campaignType = campaignType
            self.state = state
            self.constraints = constraints
            self.campaignConstraints = campaignConstraints
            self.endDate = endDate
            self.dailyBudget = dailyBudget
            self.totalBudget = totalBudget
            self.acosTargetPercentage = acosTargetPercentage
        }
    }
}
