public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct AdGroups: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var adGroups: Bol.Advertising.Path.AdGroups { .init(contract: contract) }
}

extension Bol.Advertising.Path.AdGroups {
    public func create(adGroups: [BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AdGroups.Reply.Create {
        try await self.contract.adGroups.create(BolAdvertisingContracts.API.AdGroups.Request.Create(adGroups: adGroups))
    }

    public func update(adGroups: [BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AdGroups.Reply.Update {
        try await self.contract.adGroups.update(BolAdvertisingContracts.API.AdGroups.Request.Update(adGroups: adGroups))
    }
}
