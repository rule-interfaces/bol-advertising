import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Advertising {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdGroupSuccess: Hashable, Sendable, JSON.Coded {
        @Named("adGroupId")
        public var adGroupId: String
        public var index: Int64
        @Named("adGroup")
        public var adGroup: Bol.Advertising.AdGroupResponse

        public init(adGroupId: String, index: Int64, adGroup: Bol.Advertising.AdGroupResponse) {
            self.adGroupId = adGroupId
            self.index = index
            self.adGroup = adGroup
        }
    }
}
