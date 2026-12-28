public import Bol_Advertising_Types
public import Coder
public import IETF_RFC_3339

extension Bol.Advertising.Path.Performance {
    public struct Advertiser: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Performance {
    public var advertiser: Bol.Advertising.Path.Performance.Advertiser { .init(contract: contract) }
}

extension Bol.Advertising.Path.Performance.Advertiser {
    public func get(
        periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    ) async throws(Bol.Advertising.Failure) -> Bol.Advertising.PerformanceMetrics {
        try await self.contract.performance.advertiser.get(BolAdvertisingContracts.API.Performance.Advertiser.Request.GetQuery(periodStartDate: periodStartDate, periodEndDate: periodEndDate))
    }
}
