public import TikTok

extension TikTok.OAuth.Token {
    public static func invented(_ number: Cardinal) -> Self {
        Self(access: "a\(number)", refresh: "r\(number)", lifetime: 86_400, account: "o7", scope: "user.info.basic,video.publish")
    }
}
