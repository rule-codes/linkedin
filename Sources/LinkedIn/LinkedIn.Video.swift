import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn {
    // UNFROZEN: a record of LinkedIn's answer that gains fields, such as the duration.
    @Coded(nulls: .omitted)
    public struct Video: JSON.Coded, Hashable, Sendable {
        public var status: Status
        @Named("processingFailureReason")
        public var reason: String?

        public init(status: Status, reason: String?) {
            self.status = status
            self.reason = reason
        }
    }
}
