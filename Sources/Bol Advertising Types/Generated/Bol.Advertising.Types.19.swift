import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceMetricsWithSearchTerm: Hashable, Sendable, JSON.Coded {
        @Named("searchTerm")
        public var searchTerm: String?
        @Named("keywordId")
        public var keywordId: String?
        @Named("keywordText")
        public var keywordText: String?
        @Named("keywordMatchType")
        public var keywordMatchType: Bol.Advertising.PerformanceMetricsWithSearchTerm.KeywordMatchType?
        @Named("campaignId")
        public var campaignId: String?
        @Named("adGroupId")
        public var adGroupId: String?
        @Named("averageWinningBid")
        public var averageWinningBid: Double?
        @Named("searchVolume")
        public var searchVolume: Int64?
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
            searchTerm: String? = nil,
            keywordId: String? = nil,
            keywordText: String? = nil,
            keywordMatchType: Bol.Advertising.PerformanceMetricsWithSearchTerm.KeywordMatchType? = nil,
            campaignId: String? = nil,
            adGroupId: String? = nil,
            averageWinningBid: Double? = nil,
            searchVolume: Int64? = nil,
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
            self.searchTerm = searchTerm
            self.keywordId = keywordId
            self.keywordText = keywordText
            self.keywordMatchType = keywordMatchType
            self.campaignId = campaignId
            self.adGroupId = adGroupId
            self.averageWinningBid = averageWinningBid
            self.searchVolume = searchVolume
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

extension Bol.Advertising.PerformanceMetricsWithSearchTerm.KeywordMatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXACT": .exact
            case "PHRASE": .phrase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "EXACT"
        case .phrase: "PHRASE"
        case .other(let value): value
        }
    }
}

extension Bol.Advertising.PerformanceMetricsWithSearchTerm {
    public enum KeywordMatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case phrase
        case other(String)
    }
}
