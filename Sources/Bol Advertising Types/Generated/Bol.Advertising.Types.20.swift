import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceMetricsWithCategory: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String?
        @Named("adGroupId")
        public var adGroupId: String?
        @Named("targetCategoryId")
        public var targetCategoryId: String?
        @Named("categoryId")
        public var categoryId: String?
        @Named("categoryVolume")
        public var categoryVolume: Int64?
        @Named("averageWinningBid")
        public var averageWinningBid: Double?
        @Named("impressionShare")
        public var impressionShare: Double?
        @Named("totalImpressions")
        public var totalImpressions: Int64?
        @Named("clickShare")
        public var clickShare: Double?
        @Named("totalClicks")
        public var totalClicks: Int64?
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
            campaignId: String? = nil,
            adGroupId: String? = nil,
            targetCategoryId: String? = nil,
            categoryId: String? = nil,
            categoryVolume: Int64? = nil,
            averageWinningBid: Double? = nil,
            impressionShare: Double? = nil,
            totalImpressions: Int64? = nil,
            clickShare: Double? = nil,
            totalClicks: Int64? = nil,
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
            self.campaignId = campaignId
            self.adGroupId = adGroupId
            self.targetCategoryId = targetCategoryId
            self.categoryId = categoryId
            self.categoryVolume = categoryVolume
            self.averageWinningBid = averageWinningBid
            self.impressionShare = impressionShare
            self.totalImpressions = totalImpressions
            self.clickShare = clickShare
            self.totalClicks = totalClicks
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
