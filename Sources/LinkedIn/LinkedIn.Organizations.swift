public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension LinkedIn {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            func access(
                _ query: LinkedIn.Organization.Access.Query
            ) async throws(LinkedIn.Failure) -> LinkedIn.Elements<LinkedIn.Organization.Access>

            func retrieve(id: LinkedIn.Organization.ID) async throws(LinkedIn.Failure) -> LinkedIn.Organization
        }
    }
}

extension LinkedIn.Organizations: HTTP.Interface {}

extension LinkedIn.Organizations.Access.Input: JSON.Coded {}

extension LinkedIn.Organizations.Retrieve.Input: JSON.Coded {}

extension LinkedIn.Organizations {
    public func administered() async throws(LinkedIn.Failure) -> [LinkedIn.Organization] {
        let granted = try await access(LinkedIn.Organization.Access.Query(role: .administrator, state: .approved))
        var pages: [LinkedIn.Organization] = []
        pages.reserveCapacity(granted.elements.count)
        for id in granted.elements.compactMap(\.id) {
            pages.append(try await retrieve(id: id))
        }
        return pages
    }
}
