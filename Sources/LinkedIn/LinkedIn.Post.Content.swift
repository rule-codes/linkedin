import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Post {
    @Coded(nulls: .omitted)
    @frozen public struct Content: JSON.Coded, Hashable, Sendable {
        public var media: Media?

        public init(media: Media?) {
            self.media = media
        }
    }
}
