public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Organization.Access {
    @Form
    @Coded
    @frozen public struct Query: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var role: LinkedIn.Organization.Role
        public var state: LinkedIn.Organization.State

        public init(role: LinkedIn.Organization.Role, state: LinkedIn.Organization.State) {
            self.role = role
            self.state = state
        }
    }
}
