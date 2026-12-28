public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct TargetCategories: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var targetCategories: Bol.Advertising.Path.TargetCategories { .init(contract: contract) }
}

extension Bol.Advertising.Path.TargetCategories {
    public func create(targetCategories: [Bol.Advertising.CreateTargetCategorySchema]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetCategories.Reply.Create {
        try await self.contract.targetCategories.create(BolAdvertisingContracts.API.TargetCategories.Request.Create(targetCategories: targetCategories))
    }

    public func update(
        targetCategories: [BolAdvertisingContracts.API.TargetCategories.Request.Update.TargetCategories]
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetCategories.Reply.Update {
        try await self.contract.targetCategories.update(BolAdvertisingContracts.API.TargetCategories.Request.Update(targetCategories: targetCategories))
    }
}
