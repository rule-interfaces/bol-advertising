public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct NegativeTargetCategories: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var negativeTargetCategories: Bol.Advertising.Path.NegativeTargetCategories { .init(contract: contract) }
}

extension Bol.Advertising.Path.NegativeTargetCategories {
    public func create(
        negativeTargetCategories: [Bol.Advertising.CreateNegativeTargetCategorySchema]
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Create {
        try await self.contract.negativeTargetCategories.create(BolAdvertisingContracts.API.NegativeTargetCategories.Request.Create(negativeTargetCategories: negativeTargetCategories))
    }

    public func delete(negativeTargetCategoryIds: [String]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Delete {
        try await self.contract.negativeTargetCategories.delete(BolAdvertisingContracts.API.NegativeTargetCategories.Request.Delete(negativeTargetCategoryIds: negativeTargetCategoryIds))
    }
}
