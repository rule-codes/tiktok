public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension TikTok.Upload.Receipt {
    @frozen public struct Reply: Sendable {
        public init() {}
    }
}

extension TikTok.Upload.Receipt.Reply: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = TikTok.Upload.Receipt

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> TikTok.Upload.Receipt {
        guard let receipt = TikTok.Upload.Receipt.allCases.first(where: { $0.status == input.status }) else {
            throw .malformed
        }
        input.content = nil
        return receipt
    }

    public func serialize(_ output: TikTok.Upload.Receipt, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        buffer.status = output.status
        buffer.content = nil
    }
}
