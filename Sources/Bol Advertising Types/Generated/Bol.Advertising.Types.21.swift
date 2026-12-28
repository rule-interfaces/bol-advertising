import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceMetricsWithIds: Hashable, Sendable, JSON.Coded {
        @Named("entityType")
        public var entityType: Bol.Advertising.PerformanceMetricsWithIds.EntityType?
        @Named("entityId")
        public var entityId: String?
        @Named("adGroupId")
        public var adGroupId: String?
        @Named("campaignId")
        public var campaignId: String?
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
            entityType: Bol.Advertising.PerformanceMetricsWithIds.EntityType? = nil,
            entityId: String? = nil,
            adGroupId: String? = nil,
            campaignId: String? = nil,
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
            self.entityType = entityType
            self.entityId = entityId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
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

extension Bol.Advertising.PerformanceMetricsWithIds.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAMPAIGN": .campaign
            case "AD_GROUP": .adGroup
            case "AD": .ad
            case "KEYWORD": .keyword
            case "TARGET_CATEGORY": .targetCategory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .campaign: "CAMPAIGN"
        case .adGroup: "AD_GROUP"
        case .ad: "AD"
        case .keyword: "KEYWORD"
        case .targetCategory: "TARGET_CATEGORY"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.PerformanceMetricsWithIds {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case campaign
        case adGroup
        case ad
        case keyword
        case targetCategory
        case other(String)
    }
}
