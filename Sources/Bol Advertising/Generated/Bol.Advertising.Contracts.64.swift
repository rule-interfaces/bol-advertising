public import Bol_Advertising_Types

extension Bol.Advertising.Path.FreeCredits {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.FreeCredits {
    public var list: Bol.Advertising.Path.FreeCredits.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.FreeCredits.List {
    public func callAsFunction(page: Int64? = nil, pageSize: Int64? = nil) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction {
        try await self.contract.freeCredits.list(BolAdvertisingContracts.API.FreeCredits.List.RequestValues.CallAsFunction(page: page, pageSize: pageSize))
    }
}
