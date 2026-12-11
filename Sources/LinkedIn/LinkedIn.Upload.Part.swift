import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Upload {
    @Coded
    @frozen public struct Part: JSON.Coded, Hashable, Sendable {
        @Named("uploadUrl")
        public var address: IETF.RFC.`3986`.URI
        @Named("firstByte")
        public var first: Int
        @Named("lastByte")
        public var last: Int

        public init(address: IETF.RFC.`3986`.URI, first: Int, last: Int) {
            self.address = address
            self.first = first
            self.last = last
        }
    }
}
