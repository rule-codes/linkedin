public import Form
public import JSON

extension LinkedIn.Organization {
    @frozen public struct Role: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension LinkedIn.Organization.Role: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension LinkedIn.Organization.Role: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension LinkedIn.Organization.Role: JSON.Coded, Form.Coded {}

extension LinkedIn.Organization.Role {
    public static let administrator: Self = "ADMINISTRATOR"
    public static let contentAdministrator: Self = "CONTENT_ADMINISTRATOR"
    public static let analyst: Self = "ANALYST"
}
