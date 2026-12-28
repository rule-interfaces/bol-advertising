public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct BillingAdvertiser: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var billingAdvertiser: Bol.Advertising.Path.BillingAdvertiser { .init(contract: contract) }
}
