import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpressionResponse: Hashable, Sendable, JSON.Coded {
        @Named("expressionId")
        public var expressionId: String
        @Named("targetProductId")
        public var targetProductId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        public var type: Bol.Advertising.ExpressionResponse.TypeValue
        public var value: String

        public init(expressionId: String, targetProductId: String, adGroupId: String, campaignId: String, type: Bol.Advertising.ExpressionResponse.TypeValue, value: String) {
            self.expressionId = expressionId
            self.targetProductId = targetProductId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.type = type
            self.value = value
        }
    }
}

extension Bol.Advertising.ExpressionResponse.TypeValue {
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

extension Bol.Advertising.ExpressionResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eanRelation
        case targetCategory
        case other(String)
    }
}
