public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct NegativeKeywords: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var negativeKeywords: Bol.Advertising.Path.NegativeKeywords { .init(contract: contract) }
}

extension Bol.Advertising.Path.NegativeKeywords {
    public func create(negativeKeywords: [Bol.Advertising.CreateNegativeKeywordSchema]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeKeywords.Reply.Create {
        try await self.contract.negativeKeywords.create(BolAdvertisingContracts.API.NegativeKeywords.Request.Create(negativeKeywords: negativeKeywords))
    }

    public func delete(negativeKeywordIds: [String]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeKeywords.Reply.Delete {
        try await self.contract.negativeKeywords.delete(BolAdvertisingContracts.API.NegativeKeywords.Request.Delete(negativeKeywordIds: negativeKeywordIds))
    }
}
