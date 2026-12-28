public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolAdvertisingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CampaignBudgets: CampaignBudgets.Interface, Sendable {
        public protocol Interface {
            var list: BolAdvertisingContracts.API.CampaignBudgets.List { get }
        }
    }
}

extension BolAdvertisingContracts.API.CampaignBudgets: HTTP.Interface {}
