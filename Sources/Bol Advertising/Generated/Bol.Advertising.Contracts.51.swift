public import Bol_Advertising_Types

extension Bol.Advertising.Path.TargetCategories {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.TargetCategories {
    public var list: Bol.Advertising.Path.TargetCategories.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.TargetCategories.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction {
        try await self.contract.targetCategories.list(BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
