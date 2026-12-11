public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension LinkedIn {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Videos: Videos.Interface, Sendable {
        public protocol Interface {
            func initialize(_ request: LinkedIn.Video.Initialize) async throws(LinkedIn.Failure) -> LinkedIn.Action<LinkedIn.Upload>

            func finalize(_ request: LinkedIn.Video.Finalize) async throws(LinkedIn.Failure)

            func retrieve(id: LinkedIn.Video.ID) async throws(LinkedIn.Failure) -> LinkedIn.Video
        }
    }
}

extension LinkedIn.Videos: HTTP.Interface {}

extension LinkedIn.Videos.Initialize.Input: JSON.Coded {}

extension LinkedIn.Videos.Finalize.Input: JSON.Coded {}

extension LinkedIn.Videos.Retrieve.Input: JSON.Coded {}
