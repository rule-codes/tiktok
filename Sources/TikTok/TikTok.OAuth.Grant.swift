import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension TikTok.OAuth {
    @Form
    @Coded(nulls: .omitted)
    @frozen public struct Grant: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Named("client_key")
        public var key: String
        @Named("client_secret")
        public var secret: String
        @Named("grant_type")
        public var kind: Kind
        public var code: String?
        @Named("redirect_uri")
        public var redirect: IETF.RFC.`3986`.URI?
        @Named("refresh_token")
        public var refresh: String?

        public init(
            key: String,
            secret: String,
            kind: Kind,
            code: String?,
            redirect: IETF.RFC.`3986`.URI?,
            refresh: String?
        ) {
            self.key = key
            self.secret = secret
            self.kind = kind
            self.code = code
            self.redirect = redirect
            self.refresh = refresh
        }
    }
}

extension TikTok.OAuth.Grant {
    public static func code(_ code: String, redirect: IETF.RFC.`3986`.URI, app: TikTok.App) -> Self {
        Self(key: app.key, secret: app.secret, kind: .code, code: code, redirect: redirect, refresh: nil)
    }

    public static func refresh(_ token: String, app: TikTok.App) -> Self {
        Self(key: app.key, secret: app.secret, kind: .refresh, code: nil, redirect: nil, refresh: token)
    }
}
