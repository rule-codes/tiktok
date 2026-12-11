import Coder_Macros
public import JSON
public import JSON_Macros

extension TikTok.Post.Video {
    @Coded
    @frozen public struct Source: JSON.Coded, Hashable, Sendable {
        public var source: String
        @Named("video_size")
        public var size: Int
        @Named("chunk_size")
        public var chunk: Int
        @Named("total_chunk_count")
        public var count: Int

        public init(source: String, size: Int, chunk: Int, count: Int) {
            self.source = source
            self.size = size
            self.chunk = chunk
            self.count = count
        }
    }
}

extension TikTok.Post.Video.Source {
    public static func file(size: Int, part: Int) -> Self {
        Self(
            source: "FILE_UPLOAD",
            size: size,
            chunk: TikTok.Upload.chunk(part, size: size),
            count: TikTok.Upload.parts(of: part, size: size).count
        )
    }
}
