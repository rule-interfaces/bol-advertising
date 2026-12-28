import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeTargetCategoryResponse: Hashable, Sendable, JSON.Coded {
        @Named("negativeTargetCategoryId")
        public var negativeTargetCategoryId: String
        @Named("adGroupId")
        public var adGroupId: String
        @Named("campaignId")
        public var campaignId: String
        @Named("categoryId")
        public var categoryId: String

        public init(negativeTargetCategoryId: String, adGroupId: String, campaignId: String, categoryId: String) {
            self.negativeTargetCategoryId = negativeTargetCategoryId
            self.adGroupId = adGroupId
            self.campaignId = campaignId
            self.categoryId = categoryId
        }
    }
}
