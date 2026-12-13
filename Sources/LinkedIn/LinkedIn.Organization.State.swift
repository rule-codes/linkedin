public import Form
public import JSON

extension LinkedIn.Organization {
    @frozen public struct State: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension LinkedIn.Organization.State: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension LinkedIn.Organization.State: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension LinkedIn.Organization.State: JSON.Coded, Form.Coded {}

extension LinkedIn.Organization.State {
    public static let approved: Self = "APPROVED"
    public static let requested: Self = "REQUESTED"
    public static let rejected: Self = "REJECTED"
    public static let revoked: Self = "REVOKED"
}
