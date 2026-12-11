public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension LinkedIn {
    @frozen public struct Header<Value: LosslessStringConvertible>: Sendable {
        public let name: IETF.RFC.`9110`.Field.Name
        public let status: IETF.RFC.`9110`.Status

        public init(_ name: IETF.RFC.`9110`.Field.Name, status: IETF.RFC.`9110`.Status) {
            self.name = name
            self.status = status
        }
    }
}

extension LinkedIn.Header: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Value

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Value {
        guard let field = input.headers[name].first, let value = Value(field.text) else { throw .malformed }
        input.headers.remove(name)
        input.content = nil
        return value
    }

    public func serialize(_ output: Value, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        let value: HTTP.Field.Value
        do {
            value = try HTTP.Field.Value(output.description)
        } catch {
            throw .unprintable
        }
        buffer.status = status
        buffer.headers.remove(name)
        buffer.headers.append(HTTP.Field(name: name, value: value))
        buffer.content = nil
    }
}
