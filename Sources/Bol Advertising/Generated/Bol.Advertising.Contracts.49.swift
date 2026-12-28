public import Bol_Advertising_Types

extension Bol.Advertising.Path.NegativeKeywords {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.NegativeKeywords {
    public var list: Bol.Advertising.Path.NegativeKeywords.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.NegativeKeywords.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction {
        try await self.contract.negativeKeywords.list(BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
