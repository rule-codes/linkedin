public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension LinkedIn {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func exchange(_ grant: LinkedIn.Token.Grant) async throws(LinkedIn.Failure) -> LinkedIn.Token
        }
    }
}

extension LinkedIn.Tokens: HTTP.Interface {}

extension LinkedIn.Tokens.Exchange.Input: JSON.Coded {}
