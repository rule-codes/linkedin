public import JSON

extension LinkedIn.Post {
    @frozen public enum Visibility: String, Hashable, Sendable, CaseIterable {
        case `public` = "PUBLIC"
        case connections = "CONNECTIONS"
        case members = "LOGGED_IN"
    }
}

extension LinkedIn.Post.Visibility: JSON.Coded {}
