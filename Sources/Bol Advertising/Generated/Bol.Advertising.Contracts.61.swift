public import Bol_Advertising_Types

extension Bol.Advertising.Path.AccountBudgets {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.AccountBudgets {
    public var list: Bol.Advertising.Path.AccountBudgets.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.AccountBudgets.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.AccountBudgets.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction {
        try await self.contract.accountBudgets.list(BolAdvertisingContracts.API.AccountBudgets.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
