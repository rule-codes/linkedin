public import Byte
public import HTTP
public import HTTP_Router_Interface
public import IETF_RFC_3986
public import Interface

extension LinkedIn {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Uploads: Uploads.Interface, Sendable {
        public protocol Interface {
            func send(to address: IETF.RFC.`3986`.URI, _ bytes: [Byte]) async throws(LinkedIn.Failure) -> LinkedIn.Upload.Part.Tag
        }
    }
}

extension LinkedIn.Uploads: HTTP.Interface {}

extension LinkedIn.Uploads {
    public func send(_ bytes: [Byte], of part: LinkedIn.Upload.Part) async throws(LinkedIn.Failure) -> LinkedIn.Upload.Part.Tag {
        try await send(to: part.address, bytes)
    }
}
