import Coder_Macros
public import JSON
public import JSON_Macros

extension TikTok.Post {
    @Coded(nulls: .omitted)
    @frozen public struct Status: JSON.Coded, Hashable, Sendable {
        public var status: State
        @Named("fail_reason")
        public var reason: String?
        @Named("uploaded_bytes")
        public var uploaded: Cardinal?
        @Named("publicaly_available_post_id")
        @Absent([])
        public var posts: [Int64]

        public init(status: State, reason: String?, uploaded: Cardinal?, posts: [Int64]) {
            self.status = status
            self.reason = reason
            self.uploaded = uploaded
            self.posts = posts
        }
    }
}
