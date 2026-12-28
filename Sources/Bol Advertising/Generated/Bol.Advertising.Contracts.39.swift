public import Bol_Advertising_Types

extension Bol.Advertising {
    public struct Path: Sendable {
        package let contract: BolAdvertisingContracts.API

        public init(_ api: BolAdvertisingContracts.API) { contract = api }
    }
}
