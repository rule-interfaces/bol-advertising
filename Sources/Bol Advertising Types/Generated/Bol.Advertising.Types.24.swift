public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignResponse: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        public var name: String
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("targetCountries")
        public var targetCountries: [Bol.Advertising.CampaignResponse.TargetCountries]
        @Named("targetChannels")
        public var targetChannels: [Bol.Advertising.CampaignResponse.TargetChannels]
        @Named("campaignType")
        public var campaignType: Bol.Advertising.CampaignResponse.CampaignType
        public var state: Bol.Advertising.CampaignResponse.State
        public var constraints: [Bol.Advertising.CampaignResponse.Constraints]
        @Named("campaignConstraints")
        public var campaignConstraints: [Bol.Advertising.CampaignResponse.CampaignConstraints]
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dailyBudget")
        public var dailyBudget: Bol.Advertising.CampaignResponse.DailyBudget?
        @Named("totalBudget")
        public var totalBudget: Bol.Advertising.CampaignResponse.TotalBudget?
        @Named("acosTargetPercentage")
        public var acosTargetPercentage: Double?

        public init(
            campaignId: String,
            name: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            targetCountries: [Bol.Advertising.CampaignResponse.TargetCountries],
            targetChannels: [Bol.Advertising.CampaignResponse.TargetChannels],
            campaignType: Bol.Advertising.CampaignResponse.CampaignType,
            state: Bol.Advertising.CampaignResponse.State,
            constraints: [Bol.Advertising.CampaignResponse.Constraints],
            campaignConstraints: [Bol.Advertising.CampaignResponse.CampaignConstraints],
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dailyBudget: Bol.Advertising.CampaignResponse.DailyBudget? = nil,
            totalBudget: Bol.Advertising.CampaignResponse.TotalBudget? = nil,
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

extension Bol.Advertising.CampaignResponse.DailyBudget.Currency {
    public var description: String { rawValue }
}

extension Bol.Advertising.CampaignResponse.DailyBudget {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension Bol.Advertising.CampaignResponse.TotalBudget.Currency {
    public var description: String { rawValue }
}

extension Bol.Advertising.CampaignResponse.TotalBudget {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension Bol.Advertising.CampaignResponse.TargetCountries {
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

extension Bol.Advertising.CampaignResponse.TargetChannels {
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

extension Bol.Advertising.CampaignResponse.CampaignType {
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

extension Bol.Advertising.CampaignResponse.State {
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

extension Bol.Advertising.CampaignResponse.Constraints {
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

extension Bol.Advertising.CampaignResponse.CampaignConstraints.Reason {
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

extension Bol.Advertising.CampaignResponse.CampaignConstraints {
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

extension Bol.Advertising.CampaignResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyBudget: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: Bol.Advertising.CampaignResponse.DailyBudget.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: Bol.Advertising.CampaignResponse.DailyBudget.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension Bol.Advertising.CampaignResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalBudget: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: Bol.Advertising.CampaignResponse.TotalBudget.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: Bol.Advertising.CampaignResponse.TotalBudget.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension Bol.Advertising.CampaignResponse {
    public enum TargetCountries: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}

extension Bol.Advertising.CampaignResponse {
    public enum TargetChannels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case desktop
        case mobile
        case tablet
        case app
        case other(String)
    }
}

extension Bol.Advertising.CampaignResponse {
    public enum CampaignType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension Bol.Advertising.CampaignResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}

extension Bol.Advertising.CampaignResponse {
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

extension Bol.Advertising.CampaignResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignConstraints: Hashable, Sendable, JSON.Coded {
        public var reason: Bol.Advertising.CampaignResponse.CampaignConstraints.Reason?
        @Named("creationDateTime")
        public var creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(reason: Bol.Advertising.CampaignResponse.CampaignConstraints.Reason? = nil, creationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.reason = reason
            self.creationDateTime = creationDateTime
        }
    }
}
