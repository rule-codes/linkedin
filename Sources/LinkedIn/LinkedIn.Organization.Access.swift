import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Organization {
    // UNFROZEN: a record of LinkedIn's answer that gains fields, such as the role's assignee.
    @Coded(nulls: .omitted)
    public struct Access: JSON.Coded, Hashable, Sendable {
        public var organization: LinkedIn.URN?
        @Named("organizationTarget")
        public var target: LinkedIn.URN?
        public var role: Role?
        public var state: State?

        public init(organization: LinkedIn.URN?, target: LinkedIn.URN?, role: Role?, state: State?) {
            self.organization = organization
            self.target = target
            self.role = role
            self.state = state
        }
    }
}

extension LinkedIn.Organization.Access {
    public var id: LinkedIn.Organization.ID? {
        (organization ?? target).flatMap(LinkedIn.Organization.ID.init(urn:))
    }
}
