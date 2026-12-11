public import Form
public import JSON

extension TikTok.OAuth.Grant {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case code = "authorization_code"
        case refresh = "refresh_token"
    }
}

extension TikTok.OAuth.Grant.Kind: JSON.Coded, Form.Coded {}
