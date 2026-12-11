public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110

extension TikTok.Upload {
    @frozen public enum Receipt: Hashable, Sendable, CaseIterable {
        case partial
        case complete
    }
}

extension TikTok.Upload.Receipt {
    public var status: IETF.RFC.`9110`.Status {
        switch self {
        case .partial: .partialContent
        case .complete: .created
        }
    }
}

extension TikTok.Upload.Receipt: HTTP.Reply.Coded {
    public static var reply: Reply { Reply() }
}
