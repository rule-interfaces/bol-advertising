public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct Insights: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var insights: Bol.Advertising.Path.Insights { .init(contract: contract) }
}
