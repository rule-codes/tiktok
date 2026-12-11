import IETF_RFC_9110
public import TikTok

extension TikTok.OAuth.API {
    public static func holding(_ app: TikTok.App) -> Self {
        Self(
            token: { input throws(TikTok.Failure) in
                guard input.grant.key == app.key, input.grant.secret == app.secret else {
                    throw .refused(TikTok.Error(code: "invalid_client", message: "Client key or secret is invalid.", log: nil), .unauthorized)
                }
                switch input.grant.kind {
                case .code:
                    guard input.grant.code == "c1" else {
                        throw .refused(TikTok.Error(code: "invalid_grant", message: "Authorization code is expired.", log: nil), .badRequest)
                    }
                    return .invented(1)

                case .refresh:
                    guard input.grant.refresh == "r1" else {
                        throw .refused(TikTok.Error(code: "invalid_grant", message: "Refresh token is invalid or expired.", log: nil), .badRequest)
                    }
                    return .invented(2)
                }
            }
        )
    }
}
