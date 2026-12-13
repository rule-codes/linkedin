public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_3986
import IETF_RFC_9110

extension LinkedIn.Videos.Retrieve: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "rest/videos"
        HTTP.Segment.Value<LinkedIn.Video.ID>(allowing: .unreserved)
    }
}
