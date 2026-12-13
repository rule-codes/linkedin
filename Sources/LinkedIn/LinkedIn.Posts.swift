public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension LinkedIn {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Posts: Posts.Interface, Sendable {
        public protocol Interface {
            func create(_ post: LinkedIn.Post.Create) async throws(LinkedIn.Failure) -> LinkedIn.Post.ID

            func list(_ query: LinkedIn.Post.Query) async throws(LinkedIn.Failure) -> LinkedIn.Elements<LinkedIn.Post>
        }
    }
}

extension LinkedIn.Posts: HTTP.Interface {}

extension LinkedIn.Posts.Create.Input: JSON.Coded {}

extension LinkedIn.Posts.List.Input: JSON.Coded {}
