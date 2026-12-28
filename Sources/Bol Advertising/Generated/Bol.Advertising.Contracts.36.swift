public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolAdvertisingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            var searchTerms: BolAdvertisingContracts.API.Insights.SearchTerms { get }
            var categories: BolAdvertisingContracts.API.Insights.Categories { get }
            var pdps: BolAdvertisingContracts.API.Insights.Pdps { get }
        }
    }
}

extension BolAdvertisingContracts.API.Insights: HTTP.Interface {}
