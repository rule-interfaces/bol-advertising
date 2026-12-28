public import Bol_Advertising_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolAdvertisingContracts.API.BillingAdvertiser {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.BillingAdvertiser.List.Reply.CallAsFunction
        }
    }
}

extension BolAdvertisingContracts.API.BillingAdvertiser.List: HTTP.Interface {}

extension BolAdvertisingContracts.API.BillingAdvertiser.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "advertiser/sponsored-products/budget-management/billing-advertiser/list"
    }
}

extension BolAdvertisingContracts.API.BillingAdvertiser.List {
    public enum Reply {}
}

extension BolAdvertisingContracts.API.BillingAdvertiser.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("billingAdvertisers")
        public var billingAdvertisers: [BolAdvertisingContracts.API.BillingAdvertiser.List.Reply.CallAsFunction.BillingAdvertisers]

        public init(billingAdvertisers: [BolAdvertisingContracts.API.BillingAdvertiser.List.Reply.CallAsFunction.BillingAdvertisers]) {
            self.billingAdvertisers = billingAdvertisers
        }
    }
}

extension BolAdvertisingContracts.API.BillingAdvertiser.List.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAdvertisers: Hashable, Sendable, JSON.Coded {
        @Named("advertiserId")
        public var advertiserId: String
        public var name: String

        public init(advertiserId: String, name: String) {
            self.advertiserId = advertiserId
            self.name = name
        }
    }
}
