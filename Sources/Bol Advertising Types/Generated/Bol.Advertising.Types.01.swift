import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignSuccess: Hashable, Sendable, JSON.Coded {
        @Named("campaignId")
        public var campaignId: String
        public var index: Int64
        public var campaign: Bol.Advertising.CampaignResponse

        public init(campaignId: String, index: Int64, campaign: Bol.Advertising.CampaignResponse) {
            self.campaignId = campaignId
            self.index = index
            self.campaign = campaign
        }
    }
}
