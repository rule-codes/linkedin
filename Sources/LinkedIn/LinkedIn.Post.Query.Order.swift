public import Form
public import JSON

extension LinkedIn.Post.Query {
    @frozen public enum Order: String, Hashable, Sendable, CaseIterable {
        case created = "CREATED"
        case modified = "LAST_MODIFIED"
    }
}

extension LinkedIn.Post.Query.Order: JSON.Coded, Form.Coded {}
