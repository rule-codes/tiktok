public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension TikTok.Upload.Send: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Content<HTTP.Router.Request, TikTok.Upload.Bytes>(TikTok.Upload.Bytes())
        HTTP.Header.Field<HTTP.Router.Request, TikTok.Upload.Range>(.contentRange)
        HTTP.Header.Field<HTTP.Router.Request, IETF.RFC.`9110`.MediaType>(.contentType)
        HTTP.Target.Value()
    }
}
