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

extension BolAdvertisingContracts.API.FreeCredits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.FreeCredits.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.FreeCredits.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.FreeCredits.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/budget-management/free-credits/list"
        HTTP.Body.json(BolAdvertisingContracts.API.FreeCredits.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.FreeCredits.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.FreeCredits.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(page: Int64? = nil, pageSize: Int64? = nil) {
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.FreeCredits.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.FreeCredits.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("freeCredits")
        public var freeCredits: [BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits]

        public init(freeCredits: [BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits]) {
            self.freeCredits = freeCredits
        }
    }
}

extension BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Amount.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Amount {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Spend.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Spend {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.State {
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

extension BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Amount.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Amount.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Spend: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Spend.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Spend.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case other(String)
    }
}

extension BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreeCredits: Hashable, Sendable, JSON.Coded {
        @Named("freeCreditId")
        public var freeCreditId: String
        public var name: String
        public var amount: BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Amount
        public var spend: BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Spend
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var state: BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.State
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            freeCreditId: String,
            name: String,
            amount: BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Amount,
            spend: BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Spend,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            state: BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.State,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.freeCreditId = freeCreditId
            self.name = name
            self.amount = amount
            self.spend = spend
            self.startDate = startDate
            self.state = state
            self.endDate = endDate
        }
    }
}
