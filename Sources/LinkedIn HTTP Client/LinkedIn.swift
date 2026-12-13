#if HTTPClient
    import Byte
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import LinkedIn

    extension LinkedIn {
        public static func client(
            access: String?,
            version: LinkedIn.Version,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let oauth = client.origin(IETF.RFC.`3986`.URI(unchecked: "https://www.linkedin.com"))
            var rest =
                client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://api.linkedin.com"))
                .header(IETF.RFC.`9110`.Field(name: LinkedIn.Version.field, value: try .init(version.description)))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "X-Restli-Protocol-Version"), value: .init(unchecked: "2.0.0")))
            if let access {
                rest = try rest.bearer(access)
            }
            let routes: @Sendable (IETF.RFC.`9110`.Message.Request<[Byte]>) -> HTTP.Client = { [oauth, rest] request in
                request.target.reference?.hasPrefix("/oauth/") == true ? oauth : rest
            }
            return HTTP.Client(
                send: { request throws(HTTP.Client.Error) in try await routes(request).send(request) },
                streaming: HTTP.Client.Streaming { request throws(HTTP.Client.Error) in try await routes(request).stream(request) }
            )
        }
    }
#endif
