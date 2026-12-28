import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTargetCategorySchema: Hashable, Sendable, JSON.Coded {
        @Named("categoryId")
        public var categoryId: String
        @Named("adGroupId")
        public var adGroupId: String
        public var bid: Bol.Advertising.Bid
        public var state: Bol.Advertising.CreateTargetCategorySchema.State

        public init(categoryId: String, adGroupId: String, bid: Bol.Advertising.Bid, state: Bol.Advertising.CreateTargetCategorySchema.State) {
            self.categoryId = categoryId
            self.adGroupId = adGroupId
            self.bid = bid
            self.state = state
        }
    }
}

extension Bol.Advertising.CreateTargetCategorySchema.State {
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

extension Bol.Advertising.CreateTargetCategorySchema {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case other(String)
    }
}
