public import Bol_Advertising_Types

extension Bol.Advertising.Path.CampaignBudgets {
    public struct List: Sendable {
        package let contract: BolAdvertisingContracts.API
    }
}

extension Bol.Advertising.Path.CampaignBudgets {
    public var list: Bol.Advertising.Path.CampaignBudgets.List { .init(contract: contract) }
}

extension Bol.Advertising.Path.CampaignBudgets.List {
    public func callAsFunction(
        filter: BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues.CallAsFunction.Filter? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Bol.Advertising.Failure) -> BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction {
        try await self.contract.campaignBudgets.list(BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues.CallAsFunction(filter: filter, page: page, pageSize: pageSize))
    }
}
