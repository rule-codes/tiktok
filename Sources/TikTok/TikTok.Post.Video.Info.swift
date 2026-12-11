import Coder_Macros
public import JSON
public import JSON_Macros

extension TikTok.Post.Video {
    @Coded
    @frozen public struct Info: JSON.Coded, Hashable, Sendable {
        public var title: String
        @Named("privacy_level")
        public var privacy: TikTok.Post.Privacy
        @Named("disable_comment")
        public var uncommented: Bool
        @Named("disable_duet")
        public var unduetted: Bool
        @Named("disable_stitch")
        public var unstitched: Bool

        public init(title: String, privacy: TikTok.Post.Privacy, uncommented: Bool, unduetted: Bool, unstitched: Bool) {
            self.title = title
            self.privacy = privacy
            self.uncommented = uncommented
            self.unduetted = unduetted
            self.unstitched = unstitched
        }
    }
}

extension TikTok.Post.Video.Info {
    public init(title: String, privacy: TikTok.Post.Privacy, as creator: TikTok.Post.Creator) {
        self.init(
            title: title,
            privacy: privacy,
            uncommented: creator.uncommented,
            unduetted: creator.unduetted,
            unstitched: creator.unstitched
        )
    }
}
