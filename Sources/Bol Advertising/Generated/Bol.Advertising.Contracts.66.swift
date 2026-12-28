public import Bol_Advertising_Types

extension Bol.Advertising.Path.BillingAdvertiser {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.BillingAdvertiser {
    public var list: Bol.Advertising.Path.BillingAdvertiser.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.BillingAdvertiser.List {
    public func callAsFunction() async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.BillingAdvertiser.List.Reply.CallAsFunction { try await self.contract.billingAdvertiser.list() }
}
