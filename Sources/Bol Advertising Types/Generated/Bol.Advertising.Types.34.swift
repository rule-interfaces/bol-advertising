public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBudgetResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountBudgetId")
        public var accountBudgetId: String
        public var name: String
        public var amount: Bol.Advertising.AccountBudgetResponse.Amount
        public var spend: Bol.Advertising.AccountBudgetResponse.Spend
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var state: Bol.Advertising.AccountBudgetResponse.State
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("poNumber")
        public var poNumber: String?
        @Named("billingAdvertiserId")
        public var billingAdvertiserId: String?

        public init(
            accountBudgetId: String,
            name: String,
            amount: Bol.Advertising.AccountBudgetResponse.Amount,
            spend: Bol.Advertising.AccountBudgetResponse.Spend,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            state: Bol.Advertising.AccountBudgetResponse.State,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            poNumber: String? = nil,
            billingAdvertiserId: String? = nil
        ) {
            self.accountBudgetId = accountBudgetId
            self.name = name
            self.amount = amount
            self.spend = spend
            self.startDate = startDate
            self.state = state
            self.endDate = endDate
            self.poNumber = poNumber
            self.billingAdvertiserId = billingAdvertiserId
        }
    }
}

extension Bol.Advertising.AccountBudgetResponse.Amount.Currency {
    public var description: String { rawValue }
}

extension Bol.Advertising.AccountBudgetResponse.Amount {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension Bol.Advertising.AccountBudgetResponse.Spend.Currency {
    public var description: String { rawValue }
}

extension Bol.Advertising.AccountBudgetResponse.Spend {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension Bol.Advertising.AccountBudgetResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "ARCHIVED": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .archived: "ARCHIVED"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.AccountBudgetResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: Bol.Advertising.AccountBudgetResponse.Amount.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: Bol.Advertising.AccountBudgetResponse.Amount.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension Bol.Advertising.AccountBudgetResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Spend: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: Bol.Advertising.AccountBudgetResponse.Spend.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: Bol.Advertising.AccountBudgetResponse.Spend.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension Bol.Advertising.AccountBudgetResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case other(String)
    }
}
