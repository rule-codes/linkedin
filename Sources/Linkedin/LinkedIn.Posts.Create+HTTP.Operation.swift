public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110

extension LinkedIn.Posts.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "rest/posts"
        HTTP.Body.json(LinkedIn.Post.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<LinkedIn.Header<LinkedIn.Post.ID>, LinkedIn.Failure.Refusal> {
        .init(LinkedIn.Post.ID.reply, or: LinkedIn.Failure.refusal)
    }
}
