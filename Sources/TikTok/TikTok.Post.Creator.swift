import Coder_Macros
public import JSON
public import JSON_Macros

extension TikTok.Post {
    @Coded(nulls: .omitted)
    @frozen public struct Creator: JSON.Coded, Hashable, Sendable {
        @Named("creator_username")
        public var username: String
        @Named("creator_nickname")
        @Absent("")
        public var nickname: String
        @Named("privacy_level_options")
        @Absent([])
        public var privacy: [TikTok.Post.Privacy]
        @Named("comment_disabled")
        @Absent(false)
        public var uncommented: Bool
        @Named("duet_disabled")
        @Absent(false)
        public var unduetted: Bool
        @Named("stitch_disabled")
        @Absent(false)
        public var unstitched: Bool
        @Named("max_video_post_duration_sec")
        public var duration: Cardinal?

        public init(
            username: String,
            nickname: String,
            privacy: [TikTok.Post.Privacy],
            uncommented: Bool,
            unduetted: Bool,
            unstitched: Bool,
            duration: Cardinal?
        ) {
            self.username = username
            self.nickname = nickname
            self.privacy = privacy
            self.uncommented = uncommented
            self.unduetted = unduetted
            self.unstitched = unstitched
            self.duration = duration
        }
    }
}

extension TikTok.Post.Creator {
    public var address: IETF.RFC.`3986`.URI {
        IETF.RFC.`3986`.URI(unchecked: "https://www.tiktok.com/@" + username)
    }

    public func address(of post: Int64) -> IETF.RFC.`3986`.URI {
        IETF.RFC.`3986`.URI(unchecked: "https://www.tiktok.com/@" + username + "/video/" + String(post))
    }
}
