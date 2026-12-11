public import JSON

extension TikTok.Post.Status {
    @frozen public struct State: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension TikTok.Post.Status.State {
    public static var uploading: Self { Self(rawValue: "PROCESSING_UPLOAD") }

    public static var downloading: Self { Self(rawValue: "PROCESSING_DOWNLOAD") }

    public static var sent: Self { Self(rawValue: "SEND_TO_USER_INBOX") }

    public static var complete: Self { Self(rawValue: "PUBLISH_COMPLETE") }

    public static var failed: Self { Self(rawValue: "FAILED") }
}

extension TikTok.Post.Status.State: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension TikTok.Post.Status.State: JSON.Coded {}
