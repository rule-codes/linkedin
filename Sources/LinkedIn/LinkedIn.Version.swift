public import IETF_RFC_9110
public import JSON

extension LinkedIn {
    @frozen public struct Version: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension LinkedIn.Version: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension LinkedIn.Version: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension LinkedIn.Version: JSON.Coded {}

extension LinkedIn.Version {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "LinkedIn-Version") }
}
