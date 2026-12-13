import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension TikTok.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension TikTok.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = TikTok.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> TikTok.Failure {
        let error = Self.error(in: input.content ?? [])
        if input.status.isClientError || input.status.isServerError {
            input.content = nil
            return .refused(error ?? TikTok.Error(code: "", message: "", log: nil), input.status)
        }
        guard let error, error.refuses else { throw .mismatch }
        input.content = nil
        return .refused(error, input.status)
    }

    public func serialize(_ output: TikTok.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let error, let status) = output else { throw .unprintable }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try TikTok.Error.Envelope.coder.serialize(.init(error: error), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.status = status
        buffer.headers.remove(.contentType)
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension TikTok.Failure.Refusal {
    static func error(in content: [Byte]) -> TikTok.Error? {
        do throws(JSON.Error) {
            return try TikTok.Error.Envelope.coder.parse(content.span).error
        } catch {}
        do throws(JSON.Error) {
            let grant = try TikTok.Error.Grant.coder.parse(content.span)
            return TikTok.Error(code: grant.error, message: grant.description, log: grant.log)
        } catch {}
        return nil
    }
}
