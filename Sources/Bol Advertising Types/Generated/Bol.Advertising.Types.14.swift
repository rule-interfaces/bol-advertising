import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetProductSuccess: Hashable, Sendable, JSON.Coded {
        @Named("targetProductId")
        public var targetProductId: String
        public var index: Int64
        @Named("targetProduct")
        public var targetProduct: Bol.Advertising.TargetProductResponse

        public init(targetProductId: String, index: Int64, targetProduct: Bol.Advertising.TargetProductResponse) {
            self.targetProductId = targetProductId
            self.index = index
            self.targetProduct = targetProduct
        }
    }
}
