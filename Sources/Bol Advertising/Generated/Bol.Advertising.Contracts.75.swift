public import Bol_Advertising_Types

extension Bol.Advertising.Path.Insights {
    public struct Pdps: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Insights {
    public var pdps: Bol.Advertising.Path.Insights.Pdps { .init(contract: contract) }
}

extension Bol.Advertising.Path.Insights.Pdps {
    public func get(categoryIds: [String]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Insights.Pdps.Reply.Get {
        try await self.contract.insights.pdps.get(BolAdvertisingContracts.API.Insights.Pdps.Request.Get(categoryIds: categoryIds))
    }
}
