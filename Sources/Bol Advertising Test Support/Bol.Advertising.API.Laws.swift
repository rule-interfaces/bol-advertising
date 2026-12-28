public import Bol_Advertising

extension Bol.Advertising.API {
    public enum Laws {}
}

extension Bol.Advertising.API.Laws {
    public static func reads(_ call: Bol.Advertising.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Bol.Advertising.API.router)
    }
}
