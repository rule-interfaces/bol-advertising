import Bol_Advertising
import Bol_Advertising_Test_Support
import Testing

@Suite struct `Bol.Advertising.API.Laws Tests` {}

extension `Bol.Advertising.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Bol.Advertising.API.Call = .bulkReports(.get(.init(reportId: "57089")))
        let api = Bol.Advertising.API(sending: { request in
            guard request.target.reference == "/advertiser/reporting/bulk-reports/57089" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"url":"https://example.org/report.csv"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Bol.Advertising.API.router.request(for: call).target.reference == "/advertiser/reporting/bulk-reports/57089")
        #expect(try Bol.Advertising.API.Laws.reads(call))
        #expect(try await Bol.Advertising.Path(api).bulkReport("57089").get().url?.text == "https://example.org/report.csv")
    }
}
