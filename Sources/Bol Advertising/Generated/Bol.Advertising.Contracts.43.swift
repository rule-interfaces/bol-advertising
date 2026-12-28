public import Bol_Advertising_Types

extension Bol.Advertising.Path.AdGroups {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.AdGroups {
    public var list: Bol.Advertising.Path.AdGroups.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.AdGroups.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction {
        try await self.contract.adGroups.list(BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
