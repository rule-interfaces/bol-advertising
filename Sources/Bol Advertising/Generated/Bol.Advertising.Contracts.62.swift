public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct BudgetSettings: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var budgetSettings: Bol.Advertising.Path.BudgetSettings { .init(contract: contract) }
}

extension Bol.Advertising.Path.BudgetSettings {
    public func get() async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.BudgetSettings.Reply.Get { try await self.contract.budgetSettings.get() }

    public func replace(mode: BolAdvertisingContracts.API.BudgetSettings.Request.Replace.Mode) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.BudgetSettings.Reply.Replace {
        try await self.contract.budgetSettings.replace(BolAdvertisingContracts.API.BudgetSettings.Request.Replace(mode: mode))
    }
}
