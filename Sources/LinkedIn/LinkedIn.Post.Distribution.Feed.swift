public import JSON

extension LinkedIn.Post.Distribution {
    @frozen public enum Feed: String, Hashable, Sendable, CaseIterable {
        case main = "MAIN_FEED"
        case none = "NONE"
    }
}

extension LinkedIn.Post.Distribution.Feed: JSON.Coded {}
