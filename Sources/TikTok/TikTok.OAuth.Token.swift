import Coder_Macros
public import JSON
public import JSON_Macros

extension TikTok.OAuth {
    @Coded(nulls: .omitted)
    @frozen public struct Token: JSON.Coded, Hashable, Sendable {
        @Named("access_token")
        public var access: String
        @Named("refresh_token")
        public var refresh: String?
        @Named("expires_in")
        public var lifetime: Cardinal?
        @Named("open_id")
        public var account: String?
        public var scope: String?

        public init(access: String, refresh: String?, lifetime: Cardinal?, account: String?, scope: String?) {
            self.access = access
            self.refresh = refresh
            self.lifetime = lifetime
            self.account = account
            self.scope = scope
        }
    }
}
