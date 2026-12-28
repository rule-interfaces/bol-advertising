public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct FreeCredits: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var freeCredits: Bol.Advertising.Path.FreeCredits { .init(contract: contract) }
}
