import Coder_Macros
public import JSON
public import JSON_Macros

extension TikTok.Post {
    @Coded
    @frozen public struct Video: JSON.Coded, Hashable, Sendable {
        @Named("post_info")
        public var info: Info
        @Named("source_info")
        public var source: Source

        public init(info: Info, source: Source) {
            self.info = info
            self.source = source
        }
    }
}
