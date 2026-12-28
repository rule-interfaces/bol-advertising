public import Bol_Advertising_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension BolAdvertisingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkReports: BulkReports.Interface, Sendable {
        public protocol Interface {
            func create(_ query: BolAdvertisingContracts.API.BulkReports.Request.CreateQuery) async throws(Bol.Advertising.Failure) -> Bol.Advertising.ProcessStatus
            func get(reportId: String) async throws(Bol.Advertising.Failure) -> Bol.Advertising.BulkReportResult
        }
    }
}

extension BolAdvertisingContracts.API.BulkReports: HTTP.Interface {}

extension BolAdvertisingContracts.API.BulkReports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/reporting/bulk-reports"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Accept"), .init(unchecked: "application/vnd.advertiser.v11+json"))
        HTTP.Query.form(BolAdvertisingContracts.API.BulkReports.Request.CreateQuery.self)
    }
}

extension BolAdvertisingContracts.API.BulkReports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "advertiser/reporting/bulk-reports"
        \.reportId
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Accept"), .init(unchecked: "application/vnd.advertiser.v11+json"))
    }
}

extension BolAdvertisingContracts.API.BulkReports {
    public enum Request {}
}

extension BolAdvertisingContracts.API.BulkReports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("report-type")
        public var reportType: BolAdvertisingContracts.API.BulkReports.Request.CreateQuery.ReportType
        @Named("start-date")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("end-date")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("split-by-country")
        public var splitByCountry: Bool?
        @Named("split-by-channel")
        public var splitByChannel: Bool?

        public init(
            reportType: BolAdvertisingContracts.API.BulkReports.Request.CreateQuery.ReportType,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            splitByCountry: Bool? = nil,
            splitByChannel: Bool? = nil
        ) {
            self.reportType = reportType
            self.startDate = startDate
            self.endDate = endDate
            self.splitByCountry = splitByCountry
            self.splitByChannel = splitByChannel
        }
    }
}

extension BolAdvertisingContracts.API.BulkReports.Request.CreateQuery.ReportType {
    public var description: String { rawValue }
}

extension BolAdvertisingContracts.API.BulkReports.Request.CreateQuery {
    public enum ReportType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case advertiserPerformance = "ADVERTISER_PERFORMANCE"
        case campaignPerformance = "CAMPAIGN_PERFORMANCE"
        case adGroupPerformance = "AD_GROUP_PERFORMANCE"
        case targetPagePerformance = "TARGET_PAGE_PERFORMANCE"
        case adPerformance = "AD_PERFORMANCE"
        case keywordPerformance = "KEYWORD_PERFORMANCE"
        case targetCategoryPerformance = "TARGET_CATEGORY_PERFORMANCE"
        case categoryPerformance = "CATEGORY_PERFORMANCE"
        case searchTermPerformance = "SEARCH_TERM_PERFORMANCE"
        case targetProductPerformance = "TARGET_PRODUCT_PERFORMANCE"
        case attribution = "ATTRIBUTION"
        case bidding = "BIDDING"
        case pdpPerformance = "PDP_PERFORMANCE"
        case sov = "SOV"
        case bsCampaignPerformance = "BS_CAMPAIGN_PERFORMANCE"
        case bsTargetPlacementPerformance = "BS_TARGET_PLACEMENT_PERFORMANCE"
    }
}
