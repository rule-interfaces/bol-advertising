public import Bol_Advertising_Types

extension Bol.Advertising.Path.Insights {
    public struct Categories: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Insights {
    public var categories: Bol.Advertising.Path.Insights.Categories { .init(contract: contract) }
}

extension Bol.Advertising.Path.Insights.Categories {
    public func get(categoryIds: [String]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Insights.Categories.Reply.Get {
        try await self.contract.insights.categories.get(BolAdvertisingContracts.API.Insights.Categories.Request.Get(categoryIds: categoryIds))
    }
}
