public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension LinkedIn.Videos.Initialize: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "rest/videos"
        HTTP.Query.Pair("action", "initializeUpload")
        HTTP.Body.json(LinkedIn.Video.Initialize.self)
    }
}
