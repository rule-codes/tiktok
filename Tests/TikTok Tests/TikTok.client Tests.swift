#if HTTPClient
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import TikTok
    import TikTok_HTTP_Client
    import TikTok_Test_Support

    extension TikTok.OAuth {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension TikTok.OAuth.Test.Integration {
        @Test
        func `the root built per account sends each call to TikTok's origin with the access token`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let app = TikTok.App(key: "app", secret: "invented")
            let fake = TikTok.API.served(.holding(.invented, app: app))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let tiktok = TikTok.API(over: try TikTok.client(token: "a1", over: network))

            #expect(try await tiktok.post.publish.creator() == .invented)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://open.tiktokapis.com/v2/post/publish/creator_info/query/")
            #expect(request.headers[.authorization].first?.text == "Bearer a1")
        }

        @Test
        func `the token calls go over a client without a token`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let app = TikTok.App(key: "app", secret: "invented")
            let fake = TikTok.API.served(.holding(.invented, app: app))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let oauth = TikTok.OAuth.API(over: TikTok.client(over: network))

            #expect(try await oauth.token(.refresh("r1", app: app)) == .invented(2))
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://open.tiktokapis.com/v2/oauth/token/")
            #expect(request.headers[.authorization].isEmpty)
        }
    }
#endif
