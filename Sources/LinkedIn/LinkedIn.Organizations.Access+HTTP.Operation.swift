public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension LinkedIn.Organizations.Access: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "rest/organizationAcls"
        HTTP.Query.Pair("q", "roleAssignee")
        HTTP.Query.form(LinkedIn.Organization.Access.Query.self)
    }
}
