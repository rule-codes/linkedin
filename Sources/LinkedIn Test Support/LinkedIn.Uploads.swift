public import HTTP
public import HTTP_Router
import HTTP_Router_Interface
public import LinkedIn

extension LinkedIn.Uploads {
    public static var holding: Self {
        Self(
            send: { input throws(LinkedIn.Failure) in
                LinkedIn.Upload.Part.Tag(rawValue: "part-\(input.bytes.count)")
            }
        )
    }

    public static func served(_ uploads: LinkedIn.Uploads) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: uploads) }
    }
}
