#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import TikTok

    extension TikTok {
        public static var origin: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://open.tiktokapis.com") }

        public static func client(over client: HTTP.Client) -> HTTP.Client {
            client.origin(origin)
        }

        public static func client(token: String, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(token)
        }
    }
#endif
