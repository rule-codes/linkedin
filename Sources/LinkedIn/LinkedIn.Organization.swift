import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn {
    // UNFROZEN: a record of a LinkedIn Page that gains fields, such as the logo.
    @Coded
    public struct Organization: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: ID
        @Named("localizedName")
        @Absent("")
        public var name: String
        @Named("vanityName")
        @Absent("")
        public var vanity: String

        public init(id: ID, name: String, vanity: String) {
            self.id = id
            self.name = name
            self.vanity = vanity
        }
    }
}

extension LinkedIn.Organization {
    public var urn: LinkedIn.URN { LinkedIn.URN(rawValue: "urn:li:organization:\(id)") }
}

extension LinkedIn.Organization.ID {
    public init?(urn: LinkedIn.URN) {
        let text = urn.description
        let prefix = "urn:li:organization:"
        guard text.hasPrefix(prefix), let number = Int64(text.dropFirst(prefix.count)) else { return nil }
        self.init(rawValue: number)
    }
}
