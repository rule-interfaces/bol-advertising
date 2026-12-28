public import Bol_Advertising_Types
public import Coder
public import IETF_RFC_3339

extension Bol.Advertising.Path.Performance {
    public struct TargetPage: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Performance {
    public var targetPage: Bol.Advertising.Path.Performance.TargetPage { .init(contract: contract) }
}

extension Bol.Advertising.Path.Performance.TargetPage {
    public func get(
        adGroupIds: [String],
        periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Performance.TargetPage.Reply.Get {
        try await self.contract.performance.targetPage.get(
            BolAdvertisingContracts.API.Performance.TargetPage.Request.GetQuery(adGroupIds: adGroupIds, periodStartDate: periodStartDate, periodEndDate: periodEndDate)
        )
    }
}
