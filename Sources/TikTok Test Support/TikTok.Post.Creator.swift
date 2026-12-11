public import TikTok

extension TikTok.Post.Creator {
    public static var invented: Self {
        Self(
            username: "lantern",
            nickname: "Lantern",
            privacy: [.everyone, .friends, .creator],
            uncommented: false,
            unduetted: true,
            unstitched: false,
            duration: 600
        )
    }
}
