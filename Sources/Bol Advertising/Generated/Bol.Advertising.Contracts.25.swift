public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolAdvertisingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FreeCredits: FreeCredits.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.FreeCredits.List { get }
        }
    }
}

extension BolAdvertisingContracts.API.FreeCredits: HTTP.Interface {}
