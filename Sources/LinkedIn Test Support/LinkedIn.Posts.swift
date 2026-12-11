import IETF_RFC_9110
public import LinkedIn

extension LinkedIn.Posts {
    public static func holding(_ posts: [LinkedIn.Post]) -> Self {
        Self(
            create: { input throws(LinkedIn.Failure) in
                guard input.post.author.description.hasPrefix("urn:li:organization:") else {
                    throw .refused(LinkedIn.Error(code: "FORBIDDEN", message: "author"), .forbidden)
                }
                return LinkedIn.Post.ID(rawValue: "urn:li:share:\(posts.count + 1)")
            },
            list: { input throws(LinkedIn.Failure) in
                LinkedIn.Elements(elements: Array(posts.prefix(input.query.count)))
            }
        )
    }
}

extension LinkedIn.Post {
    public static func invented(_ number: Int, video: LinkedIn.Video.ID?) -> Self {
        Self(
            id: LinkedIn.Post.ID(rawValue: "urn:li:share:\(number)"),
            content: video.map { LinkedIn.Post.Content(media: .init(id: $0)) },
            created: 1_765_400_000_000 + Int64(number)
        )
    }
}
