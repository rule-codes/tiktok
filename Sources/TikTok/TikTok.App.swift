extension TikTok {
    @frozen public struct App: Hashable, Sendable {
        public var key: String
        public var secret: String

        public init(key: String, secret: String) {
            self.key = key
            self.secret = secret
        }
    }
}
