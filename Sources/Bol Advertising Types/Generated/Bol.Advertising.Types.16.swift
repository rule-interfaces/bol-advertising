import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBudgetSuccess: Hashable, Sendable, JSON.Coded {
        @Named("accountBudgetId")
        public var accountBudgetId: String
        public var index: Int64
        @Named("accountBudget")
        public var accountBudget: Bol.Advertising.AccountBudgetResponse

        public init(accountBudgetId: String, index: Int64, accountBudget: Bol.Advertising.AccountBudgetResponse) {
            self.accountBudgetId = accountBudgetId
            self.index = index
            self.accountBudget = accountBudget
        }
    }
}
