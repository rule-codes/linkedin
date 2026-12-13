import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Token {
    @Form
    @Coded(nulls: .omitted)
    @frozen public struct Grant: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Named("grant_type")
        public var kind: Kind
        public var code: String?
        @Named("redirect_uri")
        public var redirect: IETF.RFC.`3986`.URI?
        @Named("refresh_token")
        public var refresh: String?
        @Named("client_id")
        public var client: String
        @Named("client_secret")
        public var secret: String

        public init(kind: Kind, code: String?, redirect: IETF.RFC.`3986`.URI?, refresh: String?, client: String, secret: String) {
            self.kind = kind
            self.code = code
            self.redirect = redirect
            self.refresh = refresh
            self.client = client
            self.secret = secret
        }
    }
}

extension LinkedIn.Token.Grant {
    public static func code(_ code: String, redirect: IETF.RFC.`3986`.URI, credential: LinkedIn.Credential) -> Self {
        Self(kind: .code, code: code, redirect: redirect, refresh: nil, client: credential.id, secret: credential.secret)
    }

    public static func refresh(_ token: String, credential: LinkedIn.Credential) -> Self {
        Self(kind: .refresh, code: nil, redirect: nil, refresh: token, client: credential.id, secret: credential.secret)
    }
}
