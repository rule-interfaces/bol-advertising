public import Bol_Advertising_Types

extension Bol.Advertising.Path.Keywords {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Keywords {
    public var list: Bol.Advertising.Path.Keywords.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.Keywords.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction {
        try await self.contract.keywords.list(BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
