import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Post {
    @Form
    @Coded
    @frozen public struct Query: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var author: LinkedIn.URN
        public var count: Cardinal
        @Named("sortBy")
        public var order: Order

        public init(author: LinkedIn.URN, count: Cardinal, order: Order) {
            self.author = author
            self.count = count
            self.order = order
        }
    }
}

extension LinkedIn.Post.Query {
    public init(author: LinkedIn.URN, count: Cardinal = 20) {
        self.init(author: author, count: count, order: .created)
    }
}
