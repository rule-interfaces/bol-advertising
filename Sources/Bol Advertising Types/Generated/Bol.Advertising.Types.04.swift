import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdSuccess: Hashable, Sendable, JSON.Coded {
        @Named("adId")
        public var adId: String
        public var index: Int64
        public var ad: Bol.Advertising.AdResponse

        public init(adId: String, index: Int64, ad: Bol.Advertising.AdResponse) {
            self.adId = adId
            self.index = index
            self.ad = ad
        }
    }
}
