public import IETF_RFC_9110
public import JSON

extension LinkedIn.Upload.Part {
    @frozen public struct Tag: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension LinkedIn.Upload.Part.Tag: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension LinkedIn.Upload.Part.Tag: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension LinkedIn.Upload.Part.Tag: JSON.Coded {}

extension LinkedIn.Upload.Part.Tag {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "ETag") }
}
