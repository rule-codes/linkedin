public import IETF_RFC_9110
public import JSON

extension LinkedIn.Post {
    @frozen public struct ID: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension LinkedIn.Post.ID: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension LinkedIn.Post.ID: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension LinkedIn.Post.ID: JSON.Coded {}

extension LinkedIn.Post.ID {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "x-restli-id") }
}
