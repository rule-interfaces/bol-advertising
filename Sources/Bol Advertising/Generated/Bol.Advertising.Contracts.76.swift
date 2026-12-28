public import Bol_Advertising_Types
public import Coder
public import IETF_RFC_3339

extension Bol.Advertising.Path {
    public struct BulkReports: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var bulkReports: Bol.Advertising.Path.BulkReports { .init(contract: contract) }
}

extension Bol.Advertising.Path.BulkReports {
    public func create(
        reportType: BolAdvertisingContracts.API.BulkReports.Request.CreateQuery.ReportType,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        splitByCountry: Bool? = nil,
        splitByChannel: Bool? = nil
    ) async throws(Bol.Advertising.Failure) -> Bol.Advertising.ProcessStatus {
        try await self.contract.bulkReports.create(
            BolAdvertisingContracts.API.BulkReports.Request.CreateQuery(reportType: reportType, startDate: startDate, endDate: endDate, splitByCountry: splitByCountry, splitByChannel: splitByChannel)
        )
    }
}
