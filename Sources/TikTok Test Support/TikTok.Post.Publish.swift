import IETF_RFC_9110
public import TikTok

extension TikTok.Post.Publish {
    public static func holding(_ creator: TikTok.Post.Creator) -> Self {
        Self(
            creator: { _ throws(TikTok.Failure) in creator },
            start: { input throws(TikTok.Failure) in
                guard creator.privacy.contains(input.video.info.privacy) else {
                    throw .refused(TikTok.Error(code: "privacy_level_option_mismatch", message: "privacy", log: nil), .badRequest)
                }
                return TikTok.Post.Upload(id: "v_pub_1", address: IETF.RFC.`3986`.URI(unchecked: "https://upload.example/v?id=1"))
            },
            status: { input throws(TikTok.Failure) in
                guard input.id == "v_pub_1" else {
                    throw .refused(TikTok.Error(code: "invalid_publish_id", message: "publish_id", log: nil), .notFound)
                }
                return TikTok.Post.Status(status: .complete, reason: nil, uploaded: nil, posts: [7_350_000_000_000_000_001])
            }
        )
    }
}
