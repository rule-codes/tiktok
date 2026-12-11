public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import JSON

extension TikTok.Post.Publish.Start: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v2/post/publish/video/init"
        HTTP.Segment("")
        HTTP.Body.json(TikTok.Post.Video.self)
    }

    public static var reply: TikTok.Data<TikTok.Post.Upload.Coder> {
        TikTok.data(TikTok.Post.Upload.self)
    }
}
