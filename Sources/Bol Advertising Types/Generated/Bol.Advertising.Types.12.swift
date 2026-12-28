import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNegativeTargetCategorySchema: Hashable, Sendable, JSON.Coded {
        @Named("categoryId")
        public var categoryId: String
        @Named("adGroupId")
        public var adGroupId: String

        public init(categoryId: String, adGroupId: String) {
            self.categoryId = categoryId
            self.adGroupId = adGroupId
        }
    }
}
