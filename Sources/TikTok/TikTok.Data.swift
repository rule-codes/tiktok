public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import JSON

extension TikTok {
    public typealias Data<Value: JSON.Coding> = HTTP.Reply.Answer<HTTP.Reply.JSON<JSON.Object<Value>>, TikTok.Failure.Refusal>

    public static func data<Value: JSON.Coded>(_: Value.Type) -> Data<Value.Coder> {
        .init(HTTP.Reply.JSON(JSON.Object(JSON.Member("data", Value.coder))), or: TikTok.Failure.refusal)
    }
}
