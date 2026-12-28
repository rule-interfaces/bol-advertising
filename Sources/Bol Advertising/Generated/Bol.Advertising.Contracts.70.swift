public import Bol_Advertising_Types
public import Coder
public import IETF_RFC_3339

extension Bol.Advertising.Path.Performance {
    public struct SearchTerm: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Performance {
    public var searchTerm: Bol.Advertising.Path.Performance.SearchTerm { .init(contract: contract) }
}

extension Bol.Advertising.Path.Performance.SearchTerm {
    public func get(
        adGroupIds: [String],
        periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Performance.SearchTerm.Reply.Get {
        try await self.contract.performance.searchTerm.get(
            BolAdvertisingContracts.API.Performance.SearchTerm.Request.GetQuery(adGroupIds: adGroupIds, periodStartDate: periodStartDate, periodEndDate: periodEndDate, page: page, pageSize: pageSize)
        )
    }
}
