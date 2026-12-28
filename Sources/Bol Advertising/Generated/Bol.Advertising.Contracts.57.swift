public import Bol_Advertising_Types

extension Bol.Advertising.Path.Expressions {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Expressions {
    public var list: Bol.Advertising.Path.Expressions.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.Expressions.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.Expressions.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction {
        try await self.contract.expressions.list(BolAdvertisingContracts.API.Expressions.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
