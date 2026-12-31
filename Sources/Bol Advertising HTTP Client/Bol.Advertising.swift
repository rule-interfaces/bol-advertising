#if HTTPClient
    public import Bol_Advertising
    public import IETF_RFC_3986

    extension Bol.Advertising {
        public static var origin: IETF.RFC.`3986`.URI {
            IETF.RFC.`3986`.URI(unchecked: "https://api.bol.com")
        }
    }
#endif
