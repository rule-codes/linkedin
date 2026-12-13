public import JSON

extension LinkedIn.Post {
    @frozen public enum Lifecycle: String, Hashable, Sendable, CaseIterable {
        case published = "PUBLISHED"
        case draft = "DRAFT"
    }
}

extension LinkedIn.Post.Lifecycle: JSON.Coded {}
