import Coder_Macros
public import JSON
public import JSON_Macros

extension TikTok.Post.Video {
    @Coded
    @frozen public struct Source: JSON.Coded, Hashable, Sendable {
        public var source: String
        @Named("video_size")
        public var size: Cardinal
        @Named("chunk_size")
        public var chunk: Cardinal
        @Named("total_chunk_count")
        public var count: Cardinal

        public init(source: String, size: Cardinal, chunk: Cardinal, count: Cardinal) {
            self.source = source
            self.size = size
            self.chunk = chunk
            self.count = count
        }
    }
}

extension TikTok.Post.Video.Source {
    public static func file(size: Cardinal, part: Cardinal) -> Self {
        Self(
            source: "FILE_UPLOAD",
            size: size,
            chunk: TikTok.Upload.chunk(part, size: size),
            count: Cardinal(UInt(TikTok.Upload.parts(of: part, size: size).count))
        )
    }
}
