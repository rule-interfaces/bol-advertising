import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetCategorySuccess: Hashable, Sendable, JSON.Coded {
        @Named("targetCategoryId")
        public var targetCategoryId: String
        public var index: Int64
        @Named("targetCategory")
        public var targetCategory: Bol.Advertising.TargetCategoryResponse

        public init(targetCategoryId: String, index: Int64, targetCategory: Bol.Advertising.TargetCategoryResponse) {
            self.targetCategoryId = targetCategoryId
            self.index = index
            self.targetCategory = targetCategory
        }
    }
}
