import Byte
import HTTP
import HTTP_Client
import HTTP_Client_Interface
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Synchronization
import Testing
import TikTok

extension TikTok.Upload {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension TikTok.Upload.Test.Unit {
    static let address = IETF.RFC.`3986`.URI(unchecked: "https://upload.example/v?id=1")

    @Test
    func `a part is put at the address TikTok gave, with its range and type and no token`() throws {
        let call = TikTok.Upload.Call.send(bytes("abc"), range: .init(0..<3, of: 3), type: .init("video", "mp4"), to: Self.address)
        let request = try TikTok.Upload.router.request(for: call)

        #expect(request.method == .put)
        #expect(request.target.reference == "https://upload.example/v?id=1")
        #expect(request.headers[.contentRange].first?.text == "bytes 0-2/3")
        #expect(request.headers[.contentType].first?.text == "video/mp4")
        #expect(request.headers[.authorization].isEmpty)
        #expect(text(request.content) == "abc")
        #expect(try HTTP.Law.reads(call, with: TikTok.Upload.router))
    }

    @Test
    func `a video under 5 MB goes whole, and the last part of a larger one takes what is left`() {
        let mb = 1_048_576
        func bytes(_ count: Int) -> Cardinal { Cardinal(UInt(count)) }

        #expect(TikTok.Upload.parts(of: bytes(10 * mb), size: 3) == [0..<3])
        #expect(TikTok.Upload.parts(of: bytes(10 * mb), size: bytes(25 * mb + 7)) == [0..<10 * mb, 10 * mb..<25 * mb + 7])
        #expect(TikTok.Upload.parts(of: bytes(mb), size: bytes(12 * mb)) == [0..<5 * mb, 5 * mb..<12 * mb])
        #expect(TikTok.Upload.parts(of: bytes(100 * mb), size: bytes(200 * mb)).count == 3)
    }

    @Test
    func `a range reads back from its field and refuses one that is not a range`() {
        #expect(TikTok.Upload.Range("bytes 5-9/10") == TikTok.Upload.Range(5..<10, of: 10))
        #expect(TikTok.Upload.Range("bytes 9-5/10") == nil)
        #expect(TikTok.Upload.Range("bytes 0-10/10") == nil)
        #expect(TikTok.Upload.Range("0-1/2") == nil)
    }
}

#if HTTPClient
    extension TikTok.Upload.Test.Integration {
        @Test
        func `the upload over a client without a token reads 206, 201 and a refusal`() async throws {
            let statuses = Mutex<[IETF.RFC.`9110`.Status]>([.partialContent, .created, .forbidden])
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                let status = statuses.withLock { $0.removeFirst() }
                return HTTP.Router.Response(status: status, headers: .init([]), content: [])
            }
            let upload = TikTok.Upload(over: network)
            let address = TikTok.Upload.Test.Unit.address
            let mp4 = IETF.RFC.`9110`.MediaType("video", "mp4")

            #expect(try await upload.send(bytes("ab"), range: .init(0..<2, of: 3), type: mp4, to: address) == .partial)
            #expect(try await upload.send(bytes("c"), range: .init(2..<3, of: 3), type: mp4, to: address) == .complete)
            await #expect(throws: TikTok.Failure.refused(TikTok.Error(code: "", message: "", log: nil), .forbidden)) {
                try await upload.send(bytes("c"), range: .init(2..<3, of: 3), type: mp4, to: address)
            }
            let requests = asked.withLock { $0 }
            #expect(requests.map(\.target.reference) == Array(repeating: "https://upload.example/v?id=1", count: 3))
            #expect(requests.allSatisfy { $0.headers[.authorization].isEmpty })
            #expect(requests[1].headers[.contentRange].first?.text == "bytes 2-2/3")
        }
    }
#endif
