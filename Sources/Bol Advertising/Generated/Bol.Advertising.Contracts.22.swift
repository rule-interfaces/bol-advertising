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
    public struct AccountBudgets: AccountBudgets.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.AccountBudgets.List { get }
            func create(_ request: BolAdvertisingContracts.API.AccountBudgets.Request.Create) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AccountBudgets.Reply.Create
            func update(_ request: BolAdvertisingContracts.API.AccountBudgets.Request.Update) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AccountBudgets.Reply.Update
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets: HTTP.Interface {}

extension BolAdvertisingContracts.API.AccountBudgets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/budget-management/account-budgets"
        HTTP.Body.json(BolAdvertisingContracts.API.AccountBudgets.Request.Create.self)
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "advertiser/sponsored-products/budget-management/account-budgets"
        HTTP.Body.json(BolAdvertisingContracts.API.AccountBudgets.Request.Update.self)
    }
}

extension BolAdvertisingContracts.API.AccountBudgets {
    public enum Request {}
}

extension BolAdvertisingContracts.API.AccountBudgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accountBudgets")
        public var accountBudgets: [BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets]

        public init(accountBudgets: [BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets]) {
            self.accountBudgets = accountBudgets
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountBudgets")
        public var accountBudgets: [BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets]

        public init(accountBudgets: [BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets]) {
            self.accountBudgets = accountBudgets
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.AccountBudgets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accountBudgets")
        public var accountBudgets: BolAdvertisingContracts.API.AccountBudgets.Reply.Create.AccountBudgets?

        public init(accountBudgets: BolAdvertisingContracts.API.AccountBudgets.Reply.Create.AccountBudgets? = nil) {
            self.accountBudgets = accountBudgets
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountBudgets")
        public var accountBudgets: BolAdvertisingContracts.API.AccountBudgets.Reply.Update.AccountBudgets?

        public init(accountBudgets: BolAdvertisingContracts.API.AccountBudgets.Reply.Update.AccountBudgets? = nil) {
            self.accountBudgets = accountBudgets
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets.Amount.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets.Amount {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets.Amount.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets.Amount.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBudgets: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var amount: BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets.Amount
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("poNumber")
        public var poNumber: String?
        @Named("billingAdvertiserId")
        public var billingAdvertiserId: String?

        public init(
            name: String,
            amount: BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets.Amount,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            poNumber: String? = nil,
            billingAdvertiserId: String? = nil
        ) {
            self.name = name
            self.amount = amount
            self.startDate = startDate
            self.endDate = endDate
            self.poNumber = poNumber
            self.billingAdvertiserId = billingAdvertiserId
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBudgets: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.AccountBudgetSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.AccountBudgetSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.Amount.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.Amount {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.State {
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

extension BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.Amount.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.Amount.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case other(String)
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBudgets: Hashable, Sendable, JSON.Coded {
        @Named("accountBudgetId")
        public var accountBudgetId: String
        public var name: String
        public var amount: BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.Amount
        public var state: BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.State
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("poNumber")
        public var poNumber: String?
        @Named("billingAdvertiserId")
        public var billingAdvertiserId: String?

        public init(
            accountBudgetId: String,
            name: String,
            amount: BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.Amount,
            state: BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.State,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            poNumber: String? = nil,
            billingAdvertiserId: String? = nil
        ) {
            self.accountBudgetId = accountBudgetId
            self.name = name
            self.amount = amount
            self.state = state
            self.startDate = startDate
            self.endDate = endDate
            self.poNumber = poNumber
            self.billingAdvertiserId = billingAdvertiserId
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBudgets: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.AccountBudgetSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.AccountBudgetSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}
