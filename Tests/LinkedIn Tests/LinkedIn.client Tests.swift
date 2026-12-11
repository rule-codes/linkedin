#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import LinkedIn
    import LinkedIn_HTTP_Client
    import LinkedIn_Test_Support
    import Synchronization
    import Testing

    extension LinkedIn.Version {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension LinkedIn.Version.Test.Integration {
        @Test
        func `the client sends REST calls to the API with the token and the versions, and token calls to www without them`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = LinkedIn.API.served(.holding(pages: [.invented(12)]))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let linkedin = LinkedIn.API(over: try LinkedIn.client(access: "access-1", version: "202611", over: network))

            #expect(try await linkedin.organizations.retrieve(id: 12) == .invented(12))
            _ = try await linkedin.tokens.exchange(.refresh("refresh-1", credential: .invented))

            let requests = asked.withLock { $0 }
            #expect(requests.map(\.target.reference) == ["https://api.linkedin.com/rest/organizations/12", "https://www.linkedin.com/oauth/v2/accessToken"])
            #expect(requests[0].headers[.authorization].first?.text == "Bearer access-1")
            #expect(requests[0].headers[LinkedIn.Version.field].first?.text == "202611")
            #expect(requests[0].headers[.init(unchecked: "X-Restli-Protocol-Version")].first?.text == "2.0.0")
            #expect(requests[1].headers[.authorization].isEmpty)
            #expect(requests[1].headers[LinkedIn.Version.field].isEmpty)
        }

        @Test
        func `a part goes to its own address over a client without a token`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = LinkedIn.Uploads.served(.holding)
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let uploads = LinkedIn.Uploads(over: network)
            let part = LinkedIn.Upload.Part(address: IETF.RFC.`3986`.URI(unchecked: "https://www.linkedin.com/dms-uploads/V/0"), first: 0, last: 1)

            #expect(try await uploads.send([1, 2].map { Byte(bitPattern: $0 as UInt8) }, of: part) == "part-2")
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://www.linkedin.com/dms-uploads/V/0")
            #expect(request.headers[.authorization].isEmpty)
        }
    }
#endif
