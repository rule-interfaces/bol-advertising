public import Bol_Advertising_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension BolAdvertisingContracts.API.Performance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchTerm: SearchTerm.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolAdvertisingContracts.API.Performance.SearchTerm.Request.GetQuery) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Performance.SearchTerm.Reply.Get
        }
    }
}

extension BolAdvertisingContracts.API.Performance.SearchTerm: HTTP.Interface {}

extension BolAdvertisingContracts.API.Performance.SearchTerm.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "advertiser/sponsored-products/reporting/performance/search-term"
        HTTP.Query.form(BolAdvertisingContracts.API.Performance.SearchTerm.Request.GetQuery.self).minimum(1, "ad-group-ids") { $0.adGroupIds.count }
    }
}

extension BolAdvertisingContracts.API.Performance.SearchTerm {
    public enum Request {}
}

extension BolAdvertisingContracts.API.Performance.SearchTerm.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ad-group-ids")
        public var adGroupIds: [String]
        @Named("period-start-date")
        public var periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("period-end-date")
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var page: Int64?
        @Named("page-size")
        public var pageSize: Int64?

        public init(
            adGroupIds: [String],
            periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.adGroupIds = adGroupIds
            self.periodStartDate = periodStartDate
            self.periodEndDate = periodEndDate
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension BolAdvertisingContracts.API.Performance.SearchTerm {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Performance.SearchTerm.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("entityCount")
        public var entityCount: Int32?
        public var total: BolAdvertisingContracts.API.Performance.SearchTerm.Reply.Get.Total?
        @Named("subTotals")
        public var subTotals: [Bol.Advertising.PerformanceMetricsWithSearchTerm]?

        public init(entityCount: Int32? = nil, total: BolAdvertisingContracts.API.Performance.SearchTerm.Reply.Get.Total? = nil, subTotals: [Bol.Advertising.PerformanceMetricsWithSearchTerm]? = nil) {
            self.entityCount = entityCount
            self.total = total
            self.subTotals = subTotals
        }
    }
}

extension BolAdvertisingContracts.API.Performance.SearchTerm.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Total: Hashable, Sendable, JSON.Coded {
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

        public init(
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
            roas14d: Double? = nil,
            averageWinningBid: Double? = nil,
            searchVolume: Int64? = nil,
            impressionShare: Double? = nil,
            totalImpressions: Int64? = nil,
            clickShare: Double? = nil,
            totalClicks: Int64? = nil
        ) {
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
            self.averageWinningBid = averageWinningBid
            self.searchVolume = searchVolume
            self.impressionShare = impressionShare
            self.totalImpressions = totalImpressions
            self.clickShare = clickShare
            self.totalClicks = totalClicks
        }
    }
}
