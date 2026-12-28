public import Bol_Advertising_Types

extension Bol.Advertising.Path.Ads {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.Ads {
    public var list: Bol.Advertising.Path.Ads.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.Ads.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction {
        try await self.contract.ads.list(BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
