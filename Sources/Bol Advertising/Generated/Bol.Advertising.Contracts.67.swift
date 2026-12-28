public import Bol_Advertising_Types
public import Coder
public import IETF_RFC_3339

extension Bol.Advertising.Path {
    public struct Performance: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var performance: Bol.Advertising.Path.Performance { .init(contract: contract) }
}

extension Bol.Advertising.Path.Performance {
    public func get(
        entityType: BolAdvertisingContracts.API.Performance.Request.GetQuery.EntityType,
        entityIds: [String],
        periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Performance.Reply.Get {
        try await self.contract.performance.get(
            BolAdvertisingContracts.API.Performance.Request.GetQuery(entityType: entityType, entityIds: entityIds, periodStartDate: periodStartDate, periodEndDate: periodEndDate)
        )
    }
}
