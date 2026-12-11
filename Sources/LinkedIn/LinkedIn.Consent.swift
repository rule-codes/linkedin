import Coder_Macros
public import Form
public import Form_Macros

extension LinkedIn {
    @Form
    @frozen public struct Consent: Form.Coded, Hashable, Sendable {
        @Named("response_type")
        public var response: String
        @Named("client_id")
        public var client: String
        @Named("redirect_uri")
        public var redirect: IETF.RFC.`3986`.URI
        public var state: String
        public var scope: String

        public init(response: String, client: String, redirect: IETF.RFC.`3986`.URI, state: String, scope: String) {
            self.response = response
            self.client = client
            self.redirect = redirect
            self.state = state
            self.scope = scope
        }
    }
}

extension LinkedIn.Consent {
    public init(client: String, redirect: IETF.RFC.`3986`.URI, state: String, scopes: [String]) {
        self.init(response: "code", client: client, redirect: redirect, state: state, scope: scopes.joined(separator: " "))
    }

    public var address: IETF.RFC.`3986`.URI {
        get throws(Form.Error) {
            IETF.RFC.`3986`.URI(unchecked: "https://www.linkedin.com/oauth/v2/authorization?" + (try Self.fields.text(self)))
        }
    }
}
