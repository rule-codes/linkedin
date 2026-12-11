public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension LinkedIn.Tokens.Exchange: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "oauth/v2/accessToken"
        HTTP.Body.form(LinkedIn.Token.Grant.self)
    }
}
