public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolAdvertisingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var campaigns: BolAdvertisingContracts.API.Campaigns { get }
            var adGroups: BolAdvertisingContracts.API.AdGroups { get }
            var ads: BolAdvertisingContracts.API.Ads { get }
            var keywords: BolAdvertisingContracts.API.Keywords { get }
            var negativeKeywords: BolAdvertisingContracts.API.NegativeKeywords { get }
            var targetCategories: BolAdvertisingContracts.API.TargetCategories { get }
            var negativeTargetCategories: BolAdvertisingContracts.API.NegativeTargetCategories { get }
            var targetProducts: BolAdvertisingContracts.API.TargetProducts { get }
            var expressions: BolAdvertisingContracts.API.Expressions { get }
            var campaignBudgets: BolAdvertisingContracts.API.CampaignBudgets { get }
            var accountBudgets: BolAdvertisingContracts.API.AccountBudgets { get }
            var budgetSettings: BolAdvertisingContracts.API.BudgetSettings { get }
            var freeCredits: BolAdvertisingContracts.API.FreeCredits { get }
            var billingAdvertiser: BolAdvertisingContracts.API.BillingAdvertiser { get }
            var performance: BolAdvertisingContracts.API.Performance { get }
            var insights: BolAdvertisingContracts.API.Insights { get }
            var bulkReports: BolAdvertisingContracts.API.BulkReports { get }
        }
    }
}

extension BolAdvertisingContracts.API: HTTP.Interface {}
