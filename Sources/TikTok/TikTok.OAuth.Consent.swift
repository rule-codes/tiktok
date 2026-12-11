import Coder_Macros
public import Form
public import Form_Macros

extension TikTok.OAuth {
    @Form
    @frozen public struct Consent: Form.Coded, Hashable, Sendable {
        @Named("client_key")
        public var key: String
        @Named("response_type")
        public var response: String
        public var scope: String
        @Named("redirect_uri")
        public var redirect: IETF.RFC.`3986`.URI
        public var state: String

        public init(key: String, response: String, scope: String, redirect: IETF.RFC.`3986`.URI, state: String) {
            self.key = key
            self.response = response
            self.scope = scope
            self.redirect = redirect
            self.state = state
        }
    }
}

extension TikTok.OAuth.Consent {
    public init(app: TikTok.App, scopes: [String], redirect: IETF.RFC.`3986`.URI, state: String) {
        self.init(key: app.key, response: "code", scope: scopes.joined(separator: ","), redirect: redirect, state: state)
    }

    public static var origin: String { "https://www.tiktok.com/v2/auth/authorize/" }

    public func address() throws(Form.Error) -> IETF.RFC.`3986`.URI {
        IETF.RFC.`3986`.URI(unchecked: Self.origin + "?" + (try Self.fields.text(self)))
    }
}
