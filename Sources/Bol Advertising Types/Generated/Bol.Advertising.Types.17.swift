import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceMetricsWithTargetPage: Hashable, Sendable, JSON.Coded {
        @Named("targetPage")
        public var targetPage: Bol.Advertising.PerformanceMetricsWithTargetPage.TargetPage?
        @Named("campaignId")
        public var campaignId: String?
        @Named("adGroupId")
        public var adGroupId: String?
        @Named("averageWinningBid")
        public var averageWinningBid: Double?
        public var impressions: Int64?
        public var clicks: Int64?
        public var ctr: Double?
        public var conversions14d: Int64?
        @Named("directConversions14d")
        public var directConversions14d: Int64?
        @Named("indirectConversions14d")
        public var indirectConversions14d: Int64?
        @Named("conversionRate14d")
        public var conversionRate14d: Double?
        @Named("averageCpc")
        public var averageCpc: Double?
        public var sales14d: Double?
        public var cost: Double?
        public var acos14d: Double?
        public var roas14d: Double?

        public init(
            targetPage: Bol.Advertising.PerformanceMetricsWithTargetPage.TargetPage? = nil,
            campaignId: String? = nil,
            adGroupId: String? = nil,
            averageWinningBid: Double? = nil,
            impressions: Int64? = nil,
            clicks: Int64? = nil,
            ctr: Double? = nil,
            conversions14d: Int64? = nil,
            directConversions14d: Int64? = nil,
            indirectConversions14d: Int64? = nil,
            conversionRate14d: Double? = nil,
            averageCpc: Double? = nil,
            sales14d: Double? = nil,
            cost: Double? = nil,
            acos14d: Double? = nil,
            roas14d: Double? = nil
        ) {
            self.targetPage = targetPage
            self.campaignId = campaignId
            self.adGroupId = adGroupId
            self.averageWinningBid = averageWinningBid
            self.impressions = impressions
            self.clicks = clicks
            self.ctr = ctr
            self.conversions14d = conversions14d
            self.directConversions14d = directConversions14d
            self.indirectConversions14d = indirectConversions14d
            self.conversionRate14d = conversionRate14d
            self.averageCpc = averageCpc
            self.sales14d = sales14d
            self.cost = cost
            self.acos14d = acos14d
            self.roas14d = roas14d
        }
    }
}

extension Bol.Advertising.PerformanceMetricsWithTargetPage.TargetPage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEARCH": .search
            case "CATEGORY": .category
            case "PDP": .pdp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .search: "SEARCH"
        case .category: "CATEGORY"
        case .pdp: "PDP"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.PerformanceMetricsWithTargetPage {
    public enum TargetPage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case search
        case category
        case pdp
        case other(String)
    }
}
