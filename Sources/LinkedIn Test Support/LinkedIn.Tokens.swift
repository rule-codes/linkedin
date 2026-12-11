import IETF_RFC_9110
public import LinkedIn

extension LinkedIn.Tokens {
    public static func holding(_ credential: LinkedIn.Credential) -> Self {
        Self(
            exchange: { input throws(LinkedIn.Failure) in
                let grant = input.grant
                guard grant.client == credential.id, grant.secret == credential.secret else {
                    throw .refused(LinkedIn.Error(code: "invalid_client", message: "Client authentication failed"), .unauthorized)
                }
                switch grant.kind {
                case .code where grant.code == "invented-code":
                    return LinkedIn.Token(access: "access-1", lifetime: 5_184_000, refresh: "refresh-1", ending: 31_536_000)

                case .refresh where grant.refresh == "refresh-1":
                    return LinkedIn.Token(access: "access-2", lifetime: 5_184_000, refresh: "refresh-1", ending: 30_000_000)

                default:
                    throw .refused(LinkedIn.Error(code: "invalid_grant", message: "The grant is not valid"), .badRequest)
                }
            }
        )
    }
}
