public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolAdvertisingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingAdvertiser: BillingAdvertiser.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.BillingAdvertiser.List { get }
        }
    }
}

extension BolAdvertisingContracts.API.BillingAdvertiser: HTTP.Interface {}
