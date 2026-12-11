public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import JSON

extension TikTok.Post.Publish.Creator: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v2/post/publish/creator_info/query"
        HTTP.Segment("")
    }

    public static var reply: TikTok.Data<TikTok.Post.Creator.Coder> {
        TikTok.data(TikTok.Post.Creator.self)
    }
}
