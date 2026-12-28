import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetProductResponse: Hashable, Sendable, JSON.Coded {
        @Named("targetProductId")
        public var targetProductId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        public var state: Bol.Advertising.TargetProductResponse.State
        public var bid: Bol.Advertising.Bid

        public init(targetProductId: String, adGroupId: String, campaignId: String, state: Bol.Advertising.TargetProductResponse.State, bid: Bol.Advertising.Bid) {
            self.targetProductId = targetProductId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.state = state
            self.bid = bid
        }
    }
}

extension Bol.Advertising.TargetProductResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "PAUSED": .paused
            case "ARCHIVED": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .paused: "PAUSED"
        case .archived: "ARCHIVED"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.TargetProductResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case archived
        case other(String)
    }
}
