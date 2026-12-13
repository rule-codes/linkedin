public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110

extension LinkedIn.Upload.Part.Tag: HTTP.Reply.Coded {
    public static var reply: LinkedIn.Header<Self> { LinkedIn.Header(field, status: .ok) }
}
