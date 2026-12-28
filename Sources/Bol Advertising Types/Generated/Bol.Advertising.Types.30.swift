import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetCategoryResponse: Hashable, Sendable, JSON.Coded {
        @Named("targetCategoryId")
        public var targetCategoryId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        public var bid: Bol.Advertising.Bid
        public var state: Bol.Advertising.TargetCategoryResponse.State
        public var constraints: [String]
        @Named("categoryId")
        public var categoryId: String

        public init(
            targetCategoryId: String,
            adGroupId: String,
            campaignId: String,
            bid: Bol.Advertising.Bid,
            state: Bol.Advertising.TargetCategoryResponse.State,
            constraints: [String],
            categoryId: String
        ) {
            self.targetCategoryId = targetCategoryId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.bid = bid
            self.state = state
            self.constraints = constraints
            self.categoryId = categoryId
        }
    }
}

extension Bol.Advertising.TargetCategoryResponse.State {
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

extension Bol.Advertising.TargetCategoryResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}
