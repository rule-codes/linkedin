public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110

extension LinkedIn.Uploads.Send: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Target.Value()
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply: HTTP.Reply.Answer<LinkedIn.Header<LinkedIn.Upload.Part.Tag>, LinkedIn.Failure.Refusal> {
        .init(LinkedIn.Upload.Part.Tag.reply, or: LinkedIn.Failure.refusal)
    }
}
