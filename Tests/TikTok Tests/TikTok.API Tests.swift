import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import Testing
import TikTok
import TikTok_Test_Support

extension TikTok.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension TikTok.API.Test.Unit {
    static let app = TikTok.App(key: "app", secret: "invented")

    static let back = IETF.RFC.`3986`.URI(unchecked: "https://site.example/back")

    @Test
    func `a code is exchanged with the app's key and secret in a form`() throws {
        let call = TikTok.API.Call.oauth(.token(.code("c1", redirect: Self.back, app: Self.app)))
        let request = try TikTok.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v2/oauth/token/")
        #expect(request.headers[.contentType].first?.text == "application/x-www-form-urlencoded")
        #expect(
            text(request.content)
                == "client_key=app&client_secret=invented&grant_type=authorization_code&code=c1&redirect_uri=https%3A%2F%2Fsite.example%2Fback"
        )
        #expect(try TikTok.API.Laws.reads(call))
    }

    @Test
    func `a refresh token is exchanged with the app's key and secret in a form`() throws {
        let call = TikTok.API.Call.oauth(.token(.refresh("r1", app: Self.app)))
        let request = try TikTok.API.router.request(for: call)

        #expect(request.target.reference == "/v2/oauth/token/")
        #expect(text(request.content) == "client_key=app&client_secret=invented&grant_type=refresh_token&refresh_token=r1")
        #expect(try TikTok.API.Laws.reads(call))
    }

    @Test
    func `the creator query is a post with no body`() throws {
        let call = TikTok.API.Call.post(.publish(.creator()))
        let request = try TikTok.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v2/post/publish/creator_info/query/")
        #expect(request.content == nil)
        #expect(try TikTok.API.Laws.reads(call))
    }

    @Test
    func `a direct post starts with its post info and its source info as JSON`() throws {
        let call = TikTok.API.Call.post(.publish(.start(.invented(size: 3))))
        let request = try TikTok.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v2/post/publish/video/init/")
        #expect(request.headers[.contentType].first?.text == "application/json")
        #expect(
            text(request.content)
                == #"{"post_info":{"title":"A lantern. #law","privacy_level":"SELF_ONLY","disable_comment":false,"disable_duet":true,"#
                + #""disable_stitch":false},"source_info":{"source":"FILE_UPLOAD","video_size":3,"chunk_size":3,"total_chunk_count":1}}"#
        )
        #expect(try TikTok.API.Laws.reads(call))
    }

    @Test
    func `the status query sends the publish id as JSON`() throws {
        let call = TikTok.API.Call.post(.publish(.status("v_pub_1")))
        let request = try TikTok.API.router.request(for: call)

        #expect(request.target.reference == "/v2/post/publish/status/fetch/")
        #expect(text(request.content) == #"{"publish_id":"v_pub_1"}"#)
        #expect(try TikTok.API.Laws.reads(call))
    }

    @Test
    func `the consent address names the app, the scopes joined by commas, the redirect and the state`() throws {
        let consent = TikTok.OAuth.Consent(app: Self.app, scopes: ["user.info.basic", "video.publish"], redirect: Self.back, state: "s")

        #expect(
            try consent.address().value
                == "https://www.tiktok.com/v2/auth/authorize/?client_key=app&response_type=code&scope=user.info.basic%2Cvideo.publish"
                + "&redirect_uri=https%3A%2F%2Fsite.example%2Fback&state=s"
        )
    }
}

extension TikTok.API.Test.Integration {
    static let api = TikTok.API.holding(.invented, app: TikTok.API.Test.Unit.app)

    @Test
    func `the root built over the served fake answers each call as the implementation does`() async throws {
        let tiktok = TikTok.API(sending: TikTok.API.served(Self.api))
        let app = TikTok.API.Test.Unit.app

        #expect(try await tiktok.oauth.token(.code("c1", redirect: TikTok.API.Test.Unit.back, app: app)) == .invented(1))
        #expect(try await tiktok.oauth.token(.refresh("r1", app: app)) == .invented(2))
        #expect(try await tiktok.post.publish.creator() == .invented)
        let upload = try await tiktok.post.publish.start(.invented(size: 3))
        #expect(upload == TikTok.Post.Upload(id: "v_pub_1", address: IETF.RFC.`3986`.URI(unchecked: "https://upload.example/v?id=1")))
        #expect(try await tiktok.post.publish.status(upload.id).posts == [7_350_000_000_000_000_001])
        await #expect(throws: TikTok.Failure.refused(TikTok.Error(code: "invalid_publish_id", message: "publish_id", log: nil), .notFound)) {
            try await tiktok.post.publish.status("v_pub_9")
        }
    }

    @Test
    func `a call sent through the answer equals the implementation called directly`() async {
        let oauth = Interface.Path<TikTok.API, TikTok.API>.root.appending(TikTok.API.Structure.oauth.self)
        let publish = Interface.Path<TikTok.API, TikTok.API>.root
            .appending(TikTok.API.Structure.post.self)
            .appending(TikTok.Post.API.Structure.publish.self)
        let app = TikTok.API.Test.Unit.app

        #expect(await TikTok.API.Laws.answers(TikTok.OAuth.API.Token.self, .init(.refresh("r1", app: app)), at: oauth, as: Self.api))
        #expect(await TikTok.API.Laws.answers(TikTok.OAuth.API.Token.self, .init(.refresh("r0", app: app)), at: oauth, as: Self.api))
        #expect(await TikTok.API.Laws.answers(TikTok.Post.Publish.Creator.self, .init(), at: publish, as: Self.api))
        #expect(await TikTok.API.Laws.answers(TikTok.Post.Publish.Status.self, .init("v_pub_1"), at: publish, as: Self.api))
        #expect(await TikTok.API.Laws.answers(TikTok.Post.Publish.Status.self, .init("v_pub_9"), at: publish, as: Self.api))
    }

    @Test
    func `the token endpoint's OAuth error inside a 200 answer is a refusal`() async {
        let tiktok = TikTok.API(sending: { _ in
            HTTP.Router.Response(
                status: .ok,
                headers: .init([]),
                content: bytes(#"{"error":"invalid_grant","error_description":"Refresh token is invalid or expired.","log_id":"2"}"#)
            )
        })

        await #expect(
            throws: TikTok.Failure.refused(TikTok.Error(code: "invalid_grant", message: "Refresh token is invalid or expired.", log: "2"), .ok)
        ) {
            try await tiktok.oauth.token(.refresh("r0", app: TikTok.API.Test.Unit.app))
        }
    }

    @Test
    func `an error code that is not ok inside a 200 answer is a refusal, and ok is the data`() async throws {
        let refusing = TikTok.API(sending: { _ in
            HTTP.Router.Response(
                status: .ok,
                headers: .init([]),
                content: bytes(#"{"data":{},"error":{"code":"spam_risk_too_many_posts","message":"too many","log_id":"3"}}"#)
            )
        })
        let answering = TikTok.API(sending: { _ in
            HTTP.Router.Response(
                status: .ok,
                headers: .init([]),
                content: bytes(
                    #"{"data":{"creator_username":"lantern","creator_avatar_url":"https://p.example/a","comment_disabled":true},"#
                        + #""error":{"code":"ok","message":"","log_id":"4"}}"#
                )
            )
        })

        await #expect(throws: TikTok.Failure.refused(TikTok.Error(code: "spam_risk_too_many_posts", message: "too many", log: "3"), .ok)) {
            try await refusing.post.publish.creator()
        }
        let creator = try await answering.post.publish.creator()
        #expect(creator.username == "lantern" && creator.uncommented && creator.privacy.isEmpty)
        #expect(creator.address(of: 73).value == "https://www.tiktok.com/@lantern/video/73")
    }
}
