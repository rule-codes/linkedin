import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import LinkedIn
import LinkedIn_Test_Support
import MCP
import MCP_Interface
import Testing

extension LinkedIn.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension LinkedIn.API.Test.Unit {
    @Test
    func `a code is exchanged as a form with the app's id and secret, and read back as the same call`() throws {
        let redirect = IETF.RFC.`3986`.URI(unchecked: "https://example.com/back")
        let call = LinkedIn.API.Call.tokens(.exchange(.code("c1", redirect: redirect, credential: .invented)))
        let request = try LinkedIn.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/oauth/v2/accessToken")
        #expect(
            text(request.content)
                == "grant_type=authorization_code&code=c1&redirect_uri=https%3A%2F%2Fexample.com%2Fback&client_id=client-1&client_secret=secret-1"
        )
        #expect(try LinkedIn.API.router.call(for: request) == call)
        #expect(try LinkedIn.API.Laws.reads(call))
    }

    @Test
    func `a refresh token is exchanged with the app's id and secret`() throws {
        let call = LinkedIn.API.Call.tokens(.exchange(.refresh("r1", credential: .invented)))
        let request = try LinkedIn.API.router.request(for: call)

        #expect(text(request.content) == "grant_type=refresh_token&refresh_token=r1&client_id=client-1&client_secret=secret-1")
        #expect(try LinkedIn.API.Laws.reads(call))
    }

    @Test
    func `the roles of the member are a finder with the role and state as the query`() throws {
        let call = LinkedIn.API.Call.organizations(.access(.init(role: .administrator, state: .approved)))
        let request = try LinkedIn.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/rest/organizationAcls?q=roleAssignee&role=ADMINISTRATOR&state=APPROVED")
        #expect(try LinkedIn.API.Laws.reads(call))
    }

    @Test
    func `a Page is read by its number`() throws {
        let call = LinkedIn.API.Call.organizations(.retrieve(id: 12))
        let request = try LinkedIn.API.router.request(for: call)

        #expect(request.target.reference == "/rest/organizations/12")
        #expect(try LinkedIn.API.Laws.reads(call))
    }

    @Test
    func `an upload is initialized as an action with the owner and the size`() throws {
        let call = LinkedIn.API.Call.videos(.initialize(.init(owner: "urn:li:organization:12", size: 3)))
        let request = try LinkedIn.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/rest/videos?action=initializeUpload")
        #expect(
            text(request.content)
                == #"{"initializeUploadRequest":{"owner":"urn:li:organization:12","fileSizeBytes":3,"uploadCaptions":false,"uploadThumbnail":false}}"#
        )
        #expect(try LinkedIn.API.Laws.reads(call))
    }

    @Test
    func `an upload is finalized as another action with the tags of its parts in order`() throws {
        let upload = LinkedIn.Upload(video: "urn:li:video:V", token: "u", parts: [])
        let call = LinkedIn.API.Call.videos(.finalize(.init(upload, tags: ["e1", "e2"])))
        let request = try LinkedIn.API.router.request(for: call)

        #expect(request.target.reference == "/rest/videos?action=finalizeUpload")
        #expect(text(request.content) == #"{"finalizeUploadRequest":{"video":"urn:li:video:V","uploadToken":"u","uploadedPartIds":["e1","e2"]}}"#)
        #expect(try LinkedIn.API.router.call(for: request) == call)
        #expect(try LinkedIn.API.Laws.reads(call))
    }

    @Test
    func `a video is read by its URN, with the colons escaped as Rest li asks`() throws {
        let call = LinkedIn.API.Call.videos(.retrieve(id: "urn:li:video:V"))
        let request = try LinkedIn.API.router.request(for: call)

        #expect(request.target.reference == "/rest/videos/urn%3Ali%3Avideo%3AV")
        #expect(try LinkedIn.API.Laws.reads(call))
    }

    @Test
    func `a post goes out as the Page with the video and its text in the little text format`() throws {
        let call = LinkedIn.API.Call.posts(.create(.init(text: "A (lantern) #law", author: "urn:li:organization:12", video: "urn:li:video:V")))
        let request = try LinkedIn.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/rest/posts")
        #expect(
            text(request.content)
                == #"{"author":"urn:li:organization:12","commentary":"A \\(lantern\\) #law","visibility":"PUBLIC","#
                + #""distribution":{"feedDistribution":"MAIN_FEED","targetEntities":[],"thirdPartyDistributionChannels":[]},"#
                + #""content":{"media":{"id":"urn:li:video:V"}},"lifecycleState":"PUBLISHED","isReshareDisabledByAuthor":false}"#
        )
        #expect(try LinkedIn.API.Laws.reads(call))
    }

    @Test
    func `the posts of a Page are a finder with the author escaped`() throws {
        let call = LinkedIn.API.Call.posts(.list(.init(author: "urn:li:organization:12")))
        let request = try LinkedIn.API.router.request(for: call)

        #expect(request.target.reference == "/rest/posts?q=author&author=urn%3Ali%3Aorganization%3A12&count=20&sortBy=CREATED")
        #expect(try LinkedIn.API.Laws.reads(call))
    }

    @Test
    func `a part is put to the address LinkedIn gave, as octets`() throws {
        let address = IETF.RFC.`3986`.URI(unchecked: "https://www.linkedin.com/dms-uploads/V/0?sig=x")
        let call = LinkedIn.Uploads.Call.send(to: address, bytes("ab"))
        let request = try LinkedIn.Uploads.router.request(for: call)

        #expect(request.method == .put)
        #expect(request.target.reference == "https://www.linkedin.com/dms-uploads/V/0?sig=x")
        #expect(request.headers[.contentType].first?.text == "application/octet-stream")
        #expect(text(request.content) == "ab")
        #expect(try LinkedIn.Uploads.router.call(for: request) == call)
    }

    @Test
    func `the consent address names the app, the redirect, the state and the scopes`() throws {
        let consent = LinkedIn.Consent(
            client: "client-1",
            redirect: IETF.RFC.`3986`.URI(unchecked: "https://example.com/back"),
            state: "s1",
            scopes: ["w_organization_social", "r_organization_social"]
        )

        #expect(
            try consent.address.value
                == "https://www.linkedin.com/oauth/v2/authorization?response_type=code&client_id=client-1"
                + "&redirect_uri=https%3A%2F%2Fexample.com%2Fback&state=s1&scope=w_organization_social+r_organization_social"
        )
    }

    @Test
    func `commentary escapes every reserved character and keeps a hashtag`() {
        #expect(LinkedIn.Post.commentary("#law a_b (c) @d #1 x#y # e \\") == ##"#law a\_b \(c\) \@d #1 x\#y \# e \\"##)
        #expect(LinkedIn.Post.commentary("https://rule.law/a_b?c=(d)") == #"https://rule.law/a\_b?c=\(d\)"#)
    }

    @Test
    func `a post's address is its URN on LinkedIn's feed`() {
        #expect(LinkedIn.Post.ID("urn:li:share:9").address.value == "https://www.linkedin.com/feed/update/urn:li:share:9/")
    }

    @Test
    func `the MCP tools of the root are named by the path to each operation`() {
        let tools = MCP.Server.Tool.tools(of: LinkedIn.API.holding())

        #expect(
            tools.map(\.definition.name) == [
                "tokens_exchange", "organizations_access", "organizations_retrieve", "videos_initialize", "videos_finalize",
                "videos_retrieve", "posts_create", "posts_list",
            ]
        )
    }
}

extension LinkedIn.API.Test.Integration {
    @Test
    func `the root built over the served fake answers each call as the implementation does`() async throws {
        let linkedin = LinkedIn.API(sending: LinkedIn.API.served(.holding(pages: [.invented(12)], posts: [.invented(1, video: "urn:li:video:V")])))

        let token = try await linkedin.tokens.exchange(.code("invented-code", redirect: IETF.RFC.`3986`.URI(unchecked: "https://example.com/back"), credential: .invented))
        #expect(token == LinkedIn.Token(access: "access-1", lifetime: 5_184_000, refresh: "refresh-1", ending: 31_536_000))
        #expect(try await linkedin.organizations.administered() == [.invented(12)])
        let upload = try await linkedin.videos.initialize(.init(owner: "urn:li:organization:12", size: 5_000_000)).value
        #expect(upload.parts.map(\.last) == [4_194_303, 4_999_999])
        try await linkedin.videos.finalize(.init(upload, tags: ["e1", "e2"]))
        #expect(try await linkedin.videos.retrieve(id: "urn:li:video:F") == LinkedIn.Video(status: .failed, reason: "codec"))
        #expect(try await linkedin.posts.list(.init(author: "urn:li:organization:12")).elements.map(\.video) == ["urn:li:video:V"])
    }

    @Test
    func `the URN of a new post is read from the header x-restli-id`() async throws {
        let served = LinkedIn.API.served(.holding())
        let call = LinkedIn.API.Call.posts(.create(.init(text: "A film", author: "urn:li:organization:12", video: nil)))
        let response = await served(try LinkedIn.API.router.request(for: call))

        #expect(response.status == .created)
        #expect(response.headers[LinkedIn.Post.ID.field].first?.text == "urn:li:share:1")
        #expect(response.content == nil)
        let linkedin = LinkedIn.API(sending: served)
        #expect(try await linkedin.posts.create(.init(text: "A film", author: "urn:li:organization:12", video: nil)) == "urn:li:share:1")
    }

    @Test
    func `a part's tag is read from its ETag over the served fake of the parts`() async throws {
        let uploads = LinkedIn.Uploads(sending: LinkedIn.Uploads.served(.holding))
        let part = LinkedIn.Upload.Part(address: IETF.RFC.`3986`.URI(unchecked: "https://www.linkedin.com/dms-uploads/V/0"), first: 0, last: 2)

        #expect(try await uploads.send(bytes("abc"), of: part) == "part-3")
    }

    @Test
    func `a refusal is LinkedIn's error with the status, an OAuth error included`() async {
        let linkedin = LinkedIn.API(sending: LinkedIn.API.served(.holding()))

        await #expect(throws: LinkedIn.Failure.refused(LinkedIn.Error(code: "NOT_FOUND", message: "Organization 9 not found"), .notFound)) {
            try await linkedin.organizations.retrieve(id: 9)
        }
        await #expect(throws: LinkedIn.Failure.refused(LinkedIn.Error(code: "invalid_grant", message: "The grant is not valid"), .badRequest)) {
            try await linkedin.tokens.exchange(.refresh("r9", credential: .invented))
        }
    }

    @Test
    func `a refusal whose body is not LinkedIn's error keeps its status, and an OAuth error is read as code and message`() async {
        let oauth = LinkedIn.API { _ in
            var response = HTTP.Router.Response(status: .badRequest)
            response.content = bytes(#"{"error":"invalid_request","error_description":"The provided refresh token is invalid"}"#)
            return response
        }
        await #expect(
            throws: LinkedIn.Failure.refused(LinkedIn.Error(code: "invalid_request", message: "The provided refresh token is invalid"), .badRequest)
        ) {
            try await oauth.tokens.exchange(.refresh("r1", credential: .invented))
        }
        let gateway = LinkedIn.Uploads { _ in
            var response = HTTP.Router.Response(status: .badGateway)
            response.content = bytes("<html>bad gateway</html>")
            return response
        }
        await #expect(throws: LinkedIn.Failure.refused(LinkedIn.Error(code: "", message: ""), .badGateway)) {
            try await gateway.send(to: IETF.RFC.`3986`.URI(unchecked: "https://www.linkedin.com/dms-uploads/V/0"), bytes("a"))
        }
    }

    @Test
    func `a page of posts reads a post whose content has no media as a post with no video`() async throws {
        let linkedin = LinkedIn.API { _ in
            var response = HTTP.Router.Response(status: .ok)
            response.content = bytes(
                #"{"elements":["#
                    + #"{"id":"urn:li:share:1","content":{"article":{"source":"https://rule.law/a","title":"A"}},"createdAt":1},"#
                    + #"{"id":"urn:li:share:2","content":{},"createdAt":2},"#
                    + #"{"id":"urn:li:share:3","content":{"media":{"id":"urn:li:video:V"}},"createdAt":3}"#
                    + #"]}"#
            )
            return response
        }

        let posts = try await linkedin.posts.list(.init(author: "urn:li:organization:12")).elements

        #expect(posts.map(\.id) == ["urn:li:share:1", "urn:li:share:2", "urn:li:share:3"])
        #expect(posts.map(\.video) == [nil, nil, "urn:li:video:V"])
    }

    @Test
    func `a call sent through the answer equals the implementation called directly`() async {
        let linkedin = LinkedIn.API.holding(pages: [.invented(12)])
        let organizations = Interface.Path<LinkedIn.API, LinkedIn.API>.root.appending(LinkedIn.API.Structure.organizations.self)
        let videos = Interface.Path<LinkedIn.API, LinkedIn.API>.root.appending(LinkedIn.API.Structure.videos.self)

        #expect(await LinkedIn.API.Laws.answers(LinkedIn.Organizations.Retrieve.self, .init(id: 12), at: organizations, as: linkedin))
        #expect(await LinkedIn.API.Laws.answers(LinkedIn.Organizations.Retrieve.self, .init(id: 9), at: organizations, as: linkedin))
        #expect(await LinkedIn.API.Laws.answers(LinkedIn.Videos.Retrieve.self, .init(id: "urn:li:video:V"), at: videos, as: linkedin))
    }

    @Test
    func `the recording double of the root records each call as the root's call`() async throws {
        let recording = Interface.Recording<LinkedIn.API.Call>()
        let linkedin = LinkedIn.API(answering: Interface.Recorded(LinkedIn.API.holding(pages: [.invented(12)]), in: recording))

        _ = try await linkedin.organizations.administered()

        #expect(
            recording.calls == [
                .organizations(.access(.init(role: .administrator, state: .approved))), .organizations(.retrieve(id: 12)),
            ]
        )
    }
}
