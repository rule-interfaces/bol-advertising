public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Expressions: Expressions.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.Expressions.List { get }
            func create(_ request: BolAdvertisingContracts.API.Expressions.Request.Create) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Expressions.Reply.Create
            func delete(_ request: BolAdvertisingContracts.API.Expressions.Request.Delete) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Expressions.Reply.Delete
        }
    }
}

extension BolAdvertisingContracts.API.Expressions: HTTP.Interface {}

extension BolAdvertisingContracts.API.Expressions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/campaign-management/expressions"
        HTTP.Body.json(BolAdvertisingContracts.API.Expressions.Request.Create.self)
    }
}

extension BolAdvertisingContracts.API.Expressions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "advertiser/sponsored-products/campaign-management/expressions"
        HTTP.Body.json(BolAdvertisingContracts.API.Expressions.Request.Delete.self)
    }
}

extension BolAdvertisingContracts.API.Expressions {
    public enum Request {}
}

extension BolAdvertisingContracts.API.Expressions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expressions: [BolAdvertisingContracts.API.Expressions.Request.Create.Expressions]

        public init(expressions: [BolAdvertisingContracts.API.Expressions.Request.Create.Expressions]) {
            self.expressions = expressions
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("expressionIds")
        public var expressionIds: [String]

        public init(expressionIds: [String]) {
            self.expressionIds = expressionIds
        }
    }
}

extension BolAdvertisingContracts.API.Expressions {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Expressions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expressions: BolAdvertisingContracts.API.Expressions.Reply.Create.Expressions

        public init(expressions: BolAdvertisingContracts.API.Expressions.Reply.Create.Expressions) {
            self.expressions = expressions
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var expressions: BolAdvertisingContracts.API.Expressions.Reply.Delete.Expressions

        public init(expressions: BolAdvertisingContracts.API.Expressions.Reply.Delete.Expressions) {
            self.expressions = expressions
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.Request.Create.Expressions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EAN_RELATION": .eanRelation
            case "TARGET_CATEGORY": .targetCategory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eanRelation: "EAN_RELATION"
        case .targetCategory: "TARGET_CATEGORY"
        case .other(let value): value
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.Request.Create.Expressions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eanRelation
        case targetCategory
        case other(String)
    }
}

extension BolAdvertisingContracts.API.Expressions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expressions: Hashable, Sendable, JSON.Coded {
        @Named("targetProductId")
        public var targetProductId: String
        public var type: BolAdvertisingContracts.API.Expressions.Request.Create.Expressions.TypeValue
        public var value: String

        public init(targetProductId: String, type: BolAdvertisingContracts.API.Expressions.Request.Create.Expressions.TypeValue, value: String) {
            self.targetProductId = targetProductId
            self.type = type
            self.value = value
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expressions: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.ExpressionSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.ExpressionSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}

extension BolAdvertisingContracts.API.Expressions.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expressions: Hashable, Sendable, JSON.Coded {
        public var success: [Bol.Advertising.ExpressionSuccess]?
        public var error: [Bol.Advertising.Error]?

        public init(success: [Bol.Advertising.ExpressionSuccess]? = nil, error: [Bol.Advertising.Error]? = nil) {
            self.success = success
            self.error = error
        }
    }
}
