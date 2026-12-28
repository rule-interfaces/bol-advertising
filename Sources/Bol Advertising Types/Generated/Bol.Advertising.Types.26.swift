import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupResponse: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        public var name: String
        public var state: Bol.Advertising.AdGroupResponse.State
        @Named("targetPages")
        public var targetPages: [Bol.Advertising.AdGroupResponse.TargetPages]?

        public init(adGroupId: String, campaignId: String, name: String, state: Bol.Advertising.AdGroupResponse.State, targetPages: [Bol.Advertising.AdGroupResponse.TargetPages]? = nil) {
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.name = name
            self.state = state
            self.targetPages = targetPages
        }
    }
}

extension Bol.Advertising.AdGroupResponse.TargetPages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEARCH": .search
            case "PRODUCT": .product
            case "CATEGORY": .category
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .search: "SEARCH"
        case .product: "PRODUCT"
        case .category: "CATEGORY"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.AdGroupResponse.State {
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

extension Bol.Advertising.AdGroupResponse {
    public enum TargetPages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case search
        case product
        case category
        case other(String)
    }
}

extension Bol.Advertising.AdGroupResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case archived
        case paused
        case other(String)
    }
}
