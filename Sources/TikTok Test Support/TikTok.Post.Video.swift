public import TikTok

extension TikTok.Post.Video {
    public static func invented(size: Int) -> Self {
        Self(
            info: Info(title: "A lantern. #law", privacy: .creator, as: .invented),
            source: .file(size: size, part: 10 * 1_048_576)
        )
    }
}
