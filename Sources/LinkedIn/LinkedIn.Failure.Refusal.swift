import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension LinkedIn.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension LinkedIn.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = LinkedIn.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> LinkedIn.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var error = LinkedIn.Error(code: "", message: "")
        if let content = input.content {
            do throws(JSON.Error) {
                error = LinkedIn.Error(try LinkedIn.Error.Fields.coder.parse(content.span))
            } catch {}
        }
        input.content = nil
        return .refused(error, input.status)
    }

    public func serialize(_ output: LinkedIn.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let error, let status) = output else { throw .unprintable }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try LinkedIn.Error.Fields.coder.serialize(LinkedIn.Error.Fields(error), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.status = status
        buffer.headers.remove(.contentType)
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}
