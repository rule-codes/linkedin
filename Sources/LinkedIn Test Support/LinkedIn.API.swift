public import HTTP
public import HTTP_Router
import HTTP_Router_Interface
public import LinkedIn

extension LinkedIn.API {
    public static func holding(
        credential: LinkedIn.Credential = .invented,
        pages: [LinkedIn.Organization] = [],
        posts: [LinkedIn.Post] = []
    ) -> Self {
        Self(
            tokens: .holding(credential),
            organizations: .holding(pages),
            videos: .holding,
            posts: .holding(posts)
        )
    }

    public static func served(_ api: LinkedIn.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
