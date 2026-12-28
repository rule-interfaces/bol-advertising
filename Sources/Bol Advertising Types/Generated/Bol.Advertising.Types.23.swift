public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkReportResult: Hashable, Sendable, JSON.Coded {
        @Named("urlExpireDateTime")
        public var urlExpireDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("reportExpireDateTime")
        public var reportExpireDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            urlExpireDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reportExpireDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.urlExpireDateTime = urlExpireDateTime
            self.reportExpireDateTime = reportExpireDateTime
            self.url = url
        }
    }
}
