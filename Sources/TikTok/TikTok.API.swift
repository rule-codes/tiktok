public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTok {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var oauth: TikTok.OAuth.API { get }
            var post: TikTok.Post.API { get }
        }
    }
}

extension TikTok.API: HTTP.Interface {}
