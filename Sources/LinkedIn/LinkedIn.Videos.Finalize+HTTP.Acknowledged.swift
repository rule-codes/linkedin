public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110

extension LinkedIn.Videos.Finalize: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .post
        "rest/videos"
        HTTP.Query.Pair("action", "finalizeUpload")
        HTTP.Body.json(LinkedIn.Video.Finalize.self)
    }
}
