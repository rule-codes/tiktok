import Coder_Macros
public import JSON
public import JSON_Macros

extension TikTok.Post {
    @Coded
    @frozen public struct Upload: JSON.Coded, Hashable, Sendable {
        @Named("publish_id")
        public var id: TikTok.Post.ID
        @Named("upload_url")
        public var address: IETF.RFC.`3986`.URI

        public init(id: TikTok.Post.ID, address: IETF.RFC.`3986`.URI) {
            self.id = id
            self.address = address
        }
    }
}
