public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct Expressions: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var expressions: Bol.Advertising.Path.Expressions { .init(contract: contract) }
}

extension Bol.Advertising.Path.Expressions {
    public func create(
        expressions: [BolAdvertisingContracts.API.Expressions.Request.Create.Expressions]
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Expressions.Reply.Create {
        try await self.contract.expressions.create(BolAdvertisingContracts.API.Expressions.Request.Create(expressions: expressions))
    }

    public func delete(expressionIds: [String]) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Expressions.Reply.Delete {
        try await self.contract.expressions.delete(BolAdvertisingContracts.API.Expressions.Request.Delete(expressionIds: expressionIds))
    }
}
