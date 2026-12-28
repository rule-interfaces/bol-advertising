public import Bol_Advertising_Types
public import Coder
public import IETF_RFC_3339

extension Bol.Advertising.Path.Performance {
    public struct Category: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Performance {
    public var category: Bol.Advertising.Path.Performance.Category { .init(contract: contract) }
}

extension Bol.Advertising.Path.Performance.Category {
    public func get(
        adGroupIds: [String],
        periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Performance.Category.Reply.Get {
        try await self.contract.performance.category.get(
            BolAdvertisingContracts.API.Performance.Category.Request.GetQuery(adGroupIds: adGroupIds, periodStartDate: periodStartDate, periodEndDate: periodEndDate, page: page, pageSize: pageSize)
        )
    }
}
