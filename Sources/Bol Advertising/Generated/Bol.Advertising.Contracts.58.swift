public import Bol_Advertising_Types

extension Bol.Advertising.Path {
    public struct CampaignBudgets: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path {
    public var campaignBudgets: Bol.Advertising.Path.CampaignBudgets { .init(contract: contract) }
}
