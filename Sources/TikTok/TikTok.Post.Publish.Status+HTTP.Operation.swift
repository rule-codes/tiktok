public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import JSON

extension TikTok.Post.Publish.Status: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v2/post/publish/status/fetch"
        HTTP.Segment("")
        HTTP.Body.Coded(HTTP.Body.JSON(JSON.Object(JSON.Member("publish_id", TikTok.Post.ID.coder))))
    }

    public static var reply: TikTok.Data<TikTok.Post.Status.Coder> {
        TikTok.data(TikTok.Post.Status.self)
    }
}
