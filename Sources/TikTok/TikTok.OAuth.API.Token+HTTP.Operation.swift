public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension TikTok.OAuth.API.Token: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v2/oauth/token"
        HTTP.Segment("")
        HTTP.Body.form(TikTok.OAuth.Grant.self)
    }
}
