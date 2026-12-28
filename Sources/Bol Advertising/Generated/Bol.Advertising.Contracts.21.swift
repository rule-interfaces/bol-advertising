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

extension BolAdvertisingContracts.API.AccountBudgets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.AccountBudgets.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.AccountBudgets.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/budget-management/account-budgets/list"
        HTTP.Body.json(BolAdvertisingContracts.API.AccountBudgets.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.AccountBudgets.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.AccountBudgets.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.AccountBudgets.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.AccountBudgets.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountBudgets")
        public var accountBudgets: [BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets]

        public init(accountBudgets: [BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets]) {
            self.accountBudgets = accountBudgets
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("accountBudgetIds")
        public var accountBudgetIds: [String]?
        public var names: [String]?
        @Named("poNumbers")
        public var poNumbers: [String]?
        public var states: [String]?

        public init(accountBudgetIds: [String]? = nil, names: [String]? = nil, poNumbers: [String]? = nil, states: [String]? = nil) {
            self.accountBudgetIds = accountBudgetIds
            self.names = names
            self.poNumbers = poNumbers
            self.states = states
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Amount.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Amount {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Spend.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Spend {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.State {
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

extension BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Amount.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Amount.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Spend: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Spend.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Spend.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case other(String)
    }
}

extension BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBudgets: Hashable, Sendable, JSON.Coded {
        @Named("accountBudgetId")
        public var accountBudgetId: String
        public var name: String
        public var amount: BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Amount
        public var spend: BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Spend
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var state: BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.State
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("poNumber")
        public var poNumber: String?
        @Named("billingAdvertiserId")
        public var billingAdvertiserId: String?

        public init(
            accountBudgetId: String,
            name: String,
            amount: BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Amount,
            spend: BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Spend,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            state: BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.State,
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
