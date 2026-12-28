public import Bol_Advertising_Types

extension Bol.Advertising.Path.Campaigns {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Campaigns {
    public var list: Bol.Advertising.Path.Campaigns.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.Campaigns.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction {
        try await self.contract.campaigns.list(BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
