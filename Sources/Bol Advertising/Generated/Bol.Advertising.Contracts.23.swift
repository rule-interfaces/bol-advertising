public import Bol_Advertising_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BudgetSettings: BudgetSettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.BudgetSettings.Reply.Get
            func replace(_ request: BolAdvertisingContracts.API.BudgetSettings.Request.Replace) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.BudgetSettings.Reply.Replace
        }
    }
}

extension BolAdvertisingContracts.API.BudgetSettings: HTTP.Interface {}

extension BolAdvertisingContracts.API.BudgetSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "advertiser/sponsored-products/budget-management/budget-settings"
    }
}

extension BolAdvertisingContracts.API.BudgetSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "advertiser/sponsored-products/budget-management/budget-settings"
        HTTP.Body.json(BolAdvertisingContracts.API.BudgetSettings.Request.Replace.self)
    }
}

extension BolAdvertisingContracts.API.BudgetSettings {
    public enum Request {}
}

extension BolAdvertisingContracts.API.BudgetSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var mode: BolAdvertisingContracts.API.BudgetSettings.Request.Replace.Mode

        public init(mode: BolAdvertisingContracts.API.BudgetSettings.Request.Replace.Mode) {
            self.mode = mode
        }
    }
}

extension BolAdvertisingContracts.API.BudgetSettings {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.BudgetSettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var mode: BolAdvertisingContracts.API.BudgetSettings.Reply.Get.Mode

        public init(mode: BolAdvertisingContracts.API.BudgetSettings.Reply.Get.Mode) {
            self.mode = mode
        }
    }
}

extension BolAdvertisingContracts.API.BudgetSettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var mode: BolAdvertisingContracts.API.BudgetSettings.Reply.Replace.Mode

        public init(mode: BolAdvertisingContracts.API.BudgetSettings.Reply.Replace.Mode) {
            self.mode = mode
        }
    }
}

extension BolAdvertisingContracts.API.BudgetSettings.Reply.Get.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC": .basic
            case "ADVANCED": .advanced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "BASIC"
        case .advanced: "ADVANCED"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.BudgetSettings.Reply.Get {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case advanced
        case other(String)
    }
}

extension BolAdvertisingContracts.API.BudgetSettings.Request.Replace.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC": .basic
            case "ADVANCED": .advanced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "BASIC"
        case .advanced: "ADVANCED"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.BudgetSettings.Request.Replace {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case advanced
        case other(String)
    }
}

extension BolAdvertisingContracts.API.BudgetSettings.Reply.Replace.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC": .basic
            case "ADVANCED": .advanced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "BASIC"
        case .advanced: "ADVANCED"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.BudgetSettings.Reply.Replace {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case advanced
        case other(String)
    }
}
