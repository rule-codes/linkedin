import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Post.Content {
    @Coded
    @frozen public struct Media: JSON.Coded, Hashable, Sendable {
        public var id: LinkedIn.Video.ID

        public init(id: LinkedIn.Video.ID) {
            self.id = id
        }
    }
}
