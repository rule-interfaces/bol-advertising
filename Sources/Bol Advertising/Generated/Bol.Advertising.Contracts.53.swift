public import Bol_Advertising_Types

extension Bol.Advertising.Path.NegativeTargetCategories {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.NegativeTargetCategories {
    public var list: Bol.Advertising.Path.NegativeTargetCategories.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.NegativeTargetCategories.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.NegativeTargetCategories.List.Reply.CallAsFunction {
        try await self.contract.negativeTargetCategories.list(BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
