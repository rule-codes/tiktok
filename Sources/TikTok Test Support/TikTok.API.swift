public import HTTP
public import HTTP_Router
import HTTP_Router_Interface
public import TikTok

extension TikTok.API {
    public static func holding(_ creator: TikTok.Post.Creator, app: TikTok.App) -> Self {
        Self(oauth: .holding(app), post: TikTok.Post.API(publish: .holding(creator)))
    }

    public static func served(_ api: TikTok.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
