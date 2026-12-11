public import JSON

extension LinkedIn.Organization {
    @frozen public struct ID: RawRepresentable, Hashable, Sendable {
        public let rawValue: Int64

        public init(rawValue: Int64) {
            self.rawValue = rawValue
        }
    }
}

extension LinkedIn.Organization.ID: LosslessStringConvertible {
    public init?(_ description: String) {
        guard let value = Int64(description) else { return nil }
        self.init(rawValue: value)
    }

    public var description: String { "\(rawValue)" }
}

extension LinkedIn.Organization.ID: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int64) {
        self.init(rawValue: value)
    }
}

extension LinkedIn.Organization.ID: JSON.Coded {}
