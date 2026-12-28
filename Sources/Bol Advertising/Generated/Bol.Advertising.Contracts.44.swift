public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct Ads: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var ads: Bol.Advertising.Path.Ads { .init(contract: contract) }
}

extension Bol.Advertising.Path.Ads {
    public func create(ads: [BolAdvertisingContracts.API.Ads.Request.Create.Ads]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Ads.Reply.Create {
        try await self.contract.ads.create(BolAdvertisingContracts.API.Ads.Request.Create(ads: ads))
    }

    public func update(ads: [BolAdvertisingContracts.API.Ads.Request.Update.Ads]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Ads.Reply.Update {
        try await self.contract.ads.update(BolAdvertisingContracts.API.Ads.Request.Update(ads: ads))
    }
}
