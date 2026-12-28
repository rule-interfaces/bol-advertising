public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct AccountBudgets: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var accountBudgets: Bol.Advertising.Path.AccountBudgets { .init(contract: contract) }
}

extension Bol.Advertising.Path.AccountBudgets {
    public func create(
        accountBudgets: [BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets]
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AccountBudgets.Reply.Create {
        try await self.contract.accountBudgets.create(BolAdvertisingContracts.API.AccountBudgets.Request.Create(accountBudgets: accountBudgets))
    }

    public func update(
        accountBudgets: [BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets]
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.AccountBudgets.Reply.Update {
        try await self.contract.accountBudgets.update(BolAdvertisingContracts.API.AccountBudgets.Request.Update(accountBudgets: accountBudgets))
    }
}
