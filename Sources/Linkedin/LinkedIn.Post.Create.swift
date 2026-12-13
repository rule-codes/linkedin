import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Post {
    @Coded(nulls: .omitted)
    @frozen public struct Create: JSON.Coded, Hashable, Sendable {
        public var author: LinkedIn.URN
        public var commentary: String
        public var visibility: Visibility
        public var distribution: Distribution
        public var content: LinkedIn.Post.Content?
        @Named("lifecycleState")
        public var lifecycle: Lifecycle
        @Named("isReshareDisabledByAuthor")
        public var unshared: Bool

        public init(
            author: LinkedIn.URN,
            commentary: String,
            visibility: Visibility,
            distribution: Distribution,
            content: LinkedIn.Post.Content?,
            lifecycle: Lifecycle,
            unshared: Bool
        ) {
            self.author = author
            self.commentary = commentary
            self.visibility = visibility
            self.distribution = distribution
            self.content = content
            self.lifecycle = lifecycle
            self.unshared = unshared
        }
    }
}

extension LinkedIn.Post.Create {
    public init(text: String, author: LinkedIn.URN, video: LinkedIn.Video.ID?) {
        self.init(
            author: author,
            commentary: LinkedIn.Post.commentary(text),
            visibility: .public,
            distribution: .feed,
            content: video.map { LinkedIn.Post.Content(media: .init(id: $0)) },
            lifecycle: .published,
            unshared: false
        )
    }
}
