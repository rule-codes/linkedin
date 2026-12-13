import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Upload {
    @Coded
    @frozen public struct Part: JSON.Coded, Hashable, Sendable {
        @Named("uploadUrl")
        public var address: IETF.RFC.`3986`.URI
        @Named("firstByte")
        public var first: Cardinal
        @Named("lastByte")
        public var last: Cardinal

        public init(address: IETF.RFC.`3986`.URI, first: Cardinal, last: Cardinal) {
            self.address = address
            self.first = first
            self.last = last
        }
    }
}
