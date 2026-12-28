public import Bol_Advertising_Types

extension Bol.Advertising.Path.Insights {
    public struct SearchTerms: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Insights {
    public var searchTerms: Bol.Advertising.Path.Insights.SearchTerms { .init(contract: contract) }
}

extension Bol.Advertising.Path.Insights.SearchTerms {
    public func get(searchTerms: [String]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Insights.SearchTerms.Reply.Get {
        try await self.contract.insights.searchTerms.get(BolAdvertisingContracts.API.Insights.SearchTerms.Request.Get(searchTerms: searchTerms))
    }
}
