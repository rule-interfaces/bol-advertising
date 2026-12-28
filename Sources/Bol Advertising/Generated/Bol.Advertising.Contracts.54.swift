public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct TargetProducts: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var targetProducts: Bol.Advertising.Path.TargetProducts { .init(contract: contract) }
}

extension Bol.Advertising.Path.TargetProducts {
    public func create(
        targetProducts: [BolAdvertisingContracts.API.TargetProducts.Request.Create.TargetProducts]
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetProducts.Reply.Create {
        try await self.contract.targetProducts.create(BolAdvertisingContracts.API.TargetProducts.Request.Create(targetProducts: targetProducts))
    }

    public func update(
        targetProducts: [BolAdvertisingContracts.API.TargetProducts.Request.Update.TargetProducts]
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetProducts.Reply.Update {
        try await self.contract.targetProducts.update(BolAdvertisingContracts.API.TargetProducts.Request.Update(targetProducts: targetProducts))
    }
}
