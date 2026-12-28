public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct BulkReport: Sendable {
        package let contract: BolAdvertisingContracts.API
        package let reportId: String
    }
}

extension Bol.Advertising.Path {
    public func bulkReport(_ reportId: String) -> Bol.Advertising.Path.BulkReport { .init(contract: contract, reportId: reportId) }
}

extension Bol.Advertising.Path.BulkReport {
    public func get() async throws(Bol.Advertising.Failure) -> Bol.Advertising.BulkReportResult { try await self.contract.bulkReports.get(reportId: self.reportId) }
}
