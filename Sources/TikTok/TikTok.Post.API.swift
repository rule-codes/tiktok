public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TikTok.Post {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var publish: TikTok.Post.Publish { get }
        }
    }
}

extension TikTok.Post.API: HTTP.Interface {}
