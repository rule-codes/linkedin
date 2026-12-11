import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn {
    // UNFROZEN: the token answer gains fields, such as the granted scope.
    @Coded(nulls: .omitted)
    public struct Token: JSON.Coded, Hashable, Sendable {
        @Named("access_token")
        public var access: String
        @Named("expires_in")
        public var lifetime: Int?
        @Named("refresh_token")
        public var refresh: String?
        @Named("refresh_token_expires_in")
        public var ending: Int?

        public init(access: String, lifetime: Int?, refresh: String?, ending: Int?) {
            self.access = access
            self.lifetime = lifetime
            self.refresh = refresh
            self.ending = ending
        }
    }
}
