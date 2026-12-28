public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct Campaigns: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var campaigns: Bol.Advertising.Path.Campaigns { .init(contract: contract) }
}

extension Bol.Advertising.Path.Campaigns {
    public func create(campaigns: [BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Campaigns.Reply.Create {
        try await self.contract.campaigns.create(BolAdvertisingContracts.API.Campaigns.Request.Create(campaigns: campaigns))
    }

    public func update(campaigns: [BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Campaigns.Reply.Update {
        try await self.contract.campaigns.update(BolAdvertisingContracts.API.Campaigns.Request.Update(campaigns: campaigns))
    }
}
