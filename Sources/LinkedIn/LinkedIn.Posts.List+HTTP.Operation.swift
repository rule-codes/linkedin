public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_3986
import IETF_RFC_9110

extension LinkedIn.Posts.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "rest/posts"
        HTTP.Query.Pair("q", "author")
        HTTP.Query.form(LinkedIn.Post.Query.self, allowing: .unreserved)
    }
}
