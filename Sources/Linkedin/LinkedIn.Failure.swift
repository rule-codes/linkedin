public import IETF_RFC_9110

extension LinkedIn {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(LinkedIn.Error, IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
