public import JSON

extension LinkedIn.Video {
    @frozen public struct Status: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension LinkedIn.Video.Status: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension LinkedIn.Video.Status: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension LinkedIn.Video.Status: JSON.Coded {}

extension LinkedIn.Video.Status {
    public static let waiting: Self = "WAITING_UPLOAD"
    public static let processing: Self = "PROCESSING"
    public static let available: Self = "AVAILABLE"
    public static let failed: Self = "PROCESSING_FAILED"
}
