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
import JSON
import JSON_IETF_RFC_3339

extension BolAdvertisingContracts.API.Performance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Advertiser: Advertiser.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolAdvertisingContracts.API.Performance.Advertiser.Request.GetQuery) async throws(Bol.Advertising.Failure) -> Bol.Advertising.PerformanceMetrics
        }
    }
}

extension BolAdvertisingContracts.API.Performance.Advertiser: HTTP.Interface {}

extension BolAdvertisingContracts.API.Performance.Advertiser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "advertiser/sponsored-products/reporting/performance/advertiser"
        HTTP.Query.form(BolAdvertisingContracts.API.Performance.Advertiser.Request.GetQuery.self)
    }
}

extension BolAdvertisingContracts.API.Performance.Advertiser {
    public enum Request {}
}

extension BolAdvertisingContracts.API.Performance.Advertiser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("period-start-date")
        public var periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("period-end-date")
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.periodStartDate = periodStartDate
            self.periodEndDate = periodEndDate
        }
    }
}
