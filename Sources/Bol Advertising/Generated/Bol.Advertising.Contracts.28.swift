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
    public struct TargetPage: TargetPage.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolAdvertisingContracts.API.Performance.TargetPage.Request.GetQuery) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Performance.TargetPage.Reply.Get
        }
    }
}

extension BolAdvertisingContracts.API.Performance.TargetPage: HTTP.Interface {}

extension BolAdvertisingContracts.API.Performance.TargetPage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "advertiser/sponsored-products/reporting/performance/target-page"
        HTTP.Query.form(BolAdvertisingContracts.API.Performance.TargetPage.Request.GetQuery.self).minimum(1, "ad-group-ids") { $0.adGroupIds.count }
    }
}

extension BolAdvertisingContracts.API.Performance.TargetPage {
    public enum Request {}
}

extension BolAdvertisingContracts.API.Performance.TargetPage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ad-group-ids")
        public var adGroupIds: [String]
        @Named("period-start-date")
        public var periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("period-end-date")
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(adGroupIds: [String], periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.adGroupIds = adGroupIds
            self.periodStartDate = periodStartDate
            self.periodEndDate = periodEndDate
        }
    }
}

extension BolAdvertisingContracts.API.Performance.TargetPage {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.Performance.TargetPage.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var total: BolAdvertisingContracts.API.Performance.TargetPage.Reply.Get.Total?
        @Named("subTotals")
        public var subTotals: [Bol.Advertising.PerformanceMetricsWithTargetPage]?

        public init(total: BolAdvertisingContracts.API.Performance.TargetPage.Reply.Get.Total? = nil, subTotals: [Bol.Advertising.PerformanceMetricsWithTargetPage]? = nil) {
            self.total = total
            self.subTotals = subTotals
        }
    }
}

extension BolAdvertisingContracts.API.Performance.TargetPage.Reply.Get {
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
            averageWinningBid: Double? = nil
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
        }
    }
}
