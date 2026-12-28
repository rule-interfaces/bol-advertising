public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct Keywords: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var keywords: Bol.Advertising.Path.Keywords { .init(contract: contract) }
}

extension Bol.Advertising.Path.Keywords {
    public func create(keywords: [Bol.Advertising.CreateKeywordSchema]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Keywords.Reply.Create {
        try await self.contract.keywords.create(BolAdvertisingContracts.API.Keywords.Request.Create(keywords: keywords))
    }

    public func update(keywords: [BolAdvertisingContracts.API.Keywords.Request.Update.Keywords]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Keywords.Reply.Update {
        try await self.contract.keywords.update(BolAdvertisingContracts.API.Keywords.Request.Update(keywords: keywords))
    }
}
