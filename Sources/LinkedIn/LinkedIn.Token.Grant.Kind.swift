public import Form
public import JSON

extension LinkedIn.Token.Grant {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case code = "authorization_code"
        case refresh = "refresh_token"
    }
}

extension LinkedIn.Token.Grant.Kind: JSON.Coded, Form.Coded {}
