import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeTargetCategorySuccess: Hashable, Sendable, JSON.Coded {
        @Named("negativeTargetCategoryId")
        public var negativeTargetCategoryId: String
        public var index: Int64
        @Named("negativeTargetCategory")
        public var negativeTargetCategory: Bol.Advertising.NegativeTargetCategoryResponse

        public init(negativeTargetCategoryId: String, index: Int64, negativeTargetCategory: Bol.Advertising.NegativeTargetCategoryResponse) {
            self.negativeTargetCategoryId = negativeTargetCategoryId
            self.index = index
            self.negativeTargetCategory = negativeTargetCategory
        }
    }
}
