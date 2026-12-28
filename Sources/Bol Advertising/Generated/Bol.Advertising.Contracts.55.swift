public import Bol_Advertising_Types

extension Bol.Advertising.Path.TargetProducts {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.TargetProducts {
    public var list: Bol.Advertising.Path.TargetProducts.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.TargetProducts.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction {
        try await self.contract.targetProducts.list(BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
