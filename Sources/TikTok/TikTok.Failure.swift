public import IETF_RFC_9110

extension TikTok {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(TikTok.Error, IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
