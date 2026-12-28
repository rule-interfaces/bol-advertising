public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API.CampaignBudgets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues.CallAsFunction
            ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/budget-management/campaign-budgets/list"
        HTTP.Body.json(BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues.CallAsFunction.self)
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List {
    public enum RequestValues {}
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues.CallAsFunction.Filter?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(filter: BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues.CallAsFunction.Filter? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.filter = filter
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("campaignBudgets")
        public var campaignBudgets: [BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets]

        public init(campaignBudgets: [BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets]) {
            self.campaignBudgets = campaignBudgets
        }
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("campaignIds")
        public var campaignIds: [String]?

        public init(campaignIds: [String]? = nil) {
            self.campaignIds = campaignIds
        }
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalBudget.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalBudget {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailyBudget.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailyBudget {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalSpend.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalSpend {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailySpend.Currency {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailySpend {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eur = "EUR"
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalBudget: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalBudget.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalBudget.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyBudget: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailyBudget.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailyBudget.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalSpend: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalSpend.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalSpend.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailySpend: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let currency: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailySpend.Currency

        public init(amount: Double) {
            self.amount = amount
            self.currency = .eur
        }

        private init(amount: Double, currency: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailySpend.Currency) {
            self.amount = amount
            self.currency = currency
        }
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignBudgets: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        @Named("totalBudget")
        public var totalBudget: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalBudget?
        @Named("dailyBudget")
        public var dailyBudget: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailyBudget?
        @Named("totalSpend")
        public var totalSpend: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalSpend?
        @Named("dailySpend")
        public var dailySpend: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailySpend?

        public init(
            campaignId: String,
            totalBudget: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalBudget? = nil,
            dailyBudget: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailyBudget? = nil,
            totalSpend: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalSpend? = nil,
            dailySpend: BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailySpend? = nil
        ) {
            self.campaignId = campaignId
            self.totalBudget = totalBudget
            self.dailyBudget = dailyBudget
            self.totalSpend = totalSpend
            self.dailySpend = dailySpend
        }
    }
}
